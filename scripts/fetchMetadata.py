#!/usr/bin/env python3
"""
Fetch per-sample metadata for a cohort into doc/. Run from the project root:

    python3 scripts/fetchMetadata.py <BIOPROJECT> [--gse GSExxxxx]

Writes:
  doc/<PRJ>_filereport.tsv          ENA run-level filereport (input to prepareCohort.R)
  doc/<PRJ>_biosample.csv           BioSample attributes, one row per RNA-Seq sample
  doc/<PRJ>_geo_characteristics.csv GEO series-matrix sample fields (only with --gse)

Uses only the Python standard library.
"""
import argparse
import csv
import gzip
import io
import re
import sys
import time
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path("/mnt/data/data_gc/20250713_immuno-analysis")
ENA_FIELDS = (
    "run_accession,study_accession,sample_accession,secondary_sample_accession,sample_alias,"
    "sample_title,experiment_title,library_name,library_strategy,library_layout,library_source,"
    "library_selection,instrument_model,read_count,base_count,fastq_ftp,fastq_md5"
)


def get(url, tries=5):
    for i in range(tries):
        try:
            with urllib.request.urlopen(url, timeout=120) as r:
                return r.read()
        except Exception as e:  # noqa: BLE001
            if i == tries - 1:
                raise
            print(f"retry {url}: {e}", file=sys.stderr)
            time.sleep(5 * (i + 1))


def ena_filereport(prj):
    url = (
        "https://www.ebi.ac.uk/ena/portal/api/filereport?"
        f"accession={prj}&result=read_run&fields={ENA_FIELDS}&format=tsv"
    )
    return get(url).decode()


def biosample_attributes(accessions):
    """Return {accession: {attr: value}} via NCBI efetch (batched)."""
    out = {}
    accs = sorted(set(accessions))
    for i in range(0, len(accs), 100):
        batch = ",".join(accs[i : i + 100])
        xml = get(
            "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?"
            f"db=biosample&id={batch}&retmode=xml"
        )
        root = ET.fromstring(xml)
        for bs in root.findall("BioSample"):
            rec = {"biosample": bs.get("accession")}
            for i_ in bs.findall("Ids/Id"):
                if i_.get("db") in ("GEO", "SRA"):
                    rec[i_.get("db").lower()] = i_.text
            title = bs.find("Description/Title")
            rec["title"] = title.text if title is not None else ""
            for a in bs.findall("Attributes/Attribute"):
                rec[a.get("attribute_name")] = (a.text or "").strip()
            out[rec["biosample"]] = rec
            # EBI SAMEA accessions are also returned with their primary accession
        time.sleep(0.4)
    return out


def geo_series_matrix(gse):
    """Parse !Sample_* lines of the series matrix(es) into one dict per GSM."""
    stub = gse[:-3] + "nnn"
    base = f"https://ftp.ncbi.nlm.nih.gov/geo/series/{stub}/{gse}/matrix/"
    listing = get(base).decode()
    files = sorted(set(re.findall(rf'({gse}[-\w]*_series_matrix\.txt\.gz)', listing)))
    samples = {}
    for f in files:
        text = gzip.decompress(get(base + f)).decode("utf-8", "replace")
        rows = [
            next(csv.reader([ln], delimiter="\t"))
            for ln in text.splitlines()
            if ln.startswith("!Sample_")
        ]
        gsms = next(r[1:] for r in rows if r[0] == "!Sample_geo_accession")
        recs = [dict(gsm=g, matrix_file=f) for g in gsms]
        for r in rows:
            key = r[0].removeprefix("!Sample_")
            for rec, val in zip(recs, r[1:]):
                if key == "characteristics_ch1" and ": " in val:
                    k, v = val.split(": ", 1)
                    rec[f"ch_{k.strip()}"] = v.strip()
                elif key in ("title", "source_name_ch1", "description", "molecule_ch1",
                             "platform_id", "relation"):
                    rec.setdefault(key, val)
        for rec in recs:
            samples[rec["gsm"]] = rec
    return list(samples.values())


def write_csv(path, recs):
    keys = []
    for r in recs:
        keys += [k for k in r if k not in keys]
    with open(path, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=keys)
        w.writeheader()
        w.writerows(recs)
    print(f"wrote {path} ({len(recs)} rows, {len(keys)} cols)")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("bioproject")
    ap.add_argument("--gse")
    a = ap.parse_args()
    doc = ROOT / "doc"

    fr_path = doc / f"{a.bioproject}_filereport.tsv"
    if not fr_path.exists():
        fr_path.write_text(ena_filereport(a.bioproject))
        print(f"wrote {fr_path}")
    fr = list(csv.DictReader(io.StringIO(fr_path.read_text()), delimiter="\t"))
    rna = [r for r in fr if r["library_strategy"] == "RNA-Seq"]

    bs = biosample_attributes(r["sample_accession"] for r in rna)
    recs = []
    for r in rna:
        rec = {"run": r["run_accession"], "sample_alias": r["sample_alias"]}
        rec.update(bs.get(r["sample_accession"], {"biosample": r["sample_accession"]}))
        recs.append(rec)
    write_csv(doc / f"{a.bioproject}_biosample.csv", recs)

    if a.gse:
        write_csv(doc / f"{a.bioproject}_geo_characteristics.csv", geo_series_matrix(a.gse))


if __name__ == "__main__":
    main()
