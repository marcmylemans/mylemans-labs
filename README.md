# Mylemans Labs (Labs 1–3)

Philosophy: **teach thinking, not clicking**.

This repo contains three foundational troubleshooting labs designed to feel like real IT work:
ambiguous symptoms, one underlying cause, and room for wrong paths.

## What’s included
- Markdown lab stories + checks + reflections + progressive hints (no commands)
- **Break** and **reset** PowerShell scripts per lab (idempotent where possible)
- MkDocs config to publish as a static site (GitHub Pages-ready)

## Defaults used in scripts (adjust to your lab)
- Domain: `corp.local`
- DC1 IP: `10.0.0.10`
- Lab 1 wrong DNS primary: `1.1.1.1`
- Lab 3 dead DNS option: `10.0.0.254`

## Publish locally (MkDocs)
Install:
```bash
pip install mkdocs-material
```

Serve:
```bash
mkdocs serve
```

Build:
```bash
mkdocs build
```

## Safety
Each lab includes a reset script. Labs are intended for disposable VMs.
