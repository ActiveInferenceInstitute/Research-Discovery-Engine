# Discovery Engine — system-design documentation

This directory holds the numbered Discovery Engine (DE) system-design series. It
describes the proposed Conceptual Nexus Model (CNM), the template and synthesis
pipeline, and the repository's FAIR goals, limitations, assumptions, and future
direction. These documents describe the **design and research direction**; they are
not a claim that every proposed capability is implemented in the current prototypes.

The human entry point for the repository is [`../README.md`](../README.md); the
component the design targets is [`../DE/`](../DE/README.md).

## Repository documentation

| Need | Document |
| --- | --- |
| Every long-lived document, flat | [`documentation-index.md`](documentation-index.md) |
| How to run the checks before a pull request | [`RUN_GUIDE.md`](RUN_GUIDE.md) |
| Measured arm wall times, test counts and finding counts (**generated**) | [`GATE_METRICS.md`](GATE_METRICS.md) |
| What the pinned GNN conformance job parses | [`../.github/GNN.md`](../.github/GNN.md) |
| Canonical parser pin (`gnn-importer-pin/v1`) | [`../.github/gnn-pin.json`](../.github/gnn-pin.json) |
| Repository overview, contribution scope, backlog | [`../README.md`](../README.md), [`../CONTRIBUTING.md`](../CONTRIBUTING.md), [`../TO-DO.md`](../TO-DO.md) |

## Reading order

| # | Document | Topic |
| --- | --- | --- |
| 0 | [`0. DE-Paper-Outline.md`](0.%20DE-Paper-Outline.md) | Condensed outline that mirrors the published paper (arXiv 2505.17500); start here. |
| 1 | [`1. Overview.md`](1.%20Overview.md) | Framework overview and the case for a machine-operable knowledge system. |
| 2 | [`2. Motivation.md`](2.%20Motivation.md) | Why document-centric literature does not scale. |
| 3 | [`3. Architecture.md`](3.%20Architecture.md) | Component architecture of the Discovery Engine. |
| 4 | [`4. Key Concepts.md`](4.%20Key%20Concepts.md) | Concepts and vocabulary used by the CNM. |
| 5 | [`5. System.md`](5.%20System.md) | Template system and self-consistent refinement. |
| 6 | [`6. FAIR Principles.md`](6.%20FAIR%20Principles.md) | FAIR principles and interoperability. |
| 7 | [`7. AI Integration.md`](7.%20AI%20Integration.md) | LLM/agent integration points. |
| 8 | [`8. Synthesis.md`](8.%20Synthesis.md) | Knowledge synthesis pipeline. |
| 9 | [`9. Use Cases.md`](9.%20Use%20Cases.md) | Worked use cases. |
| 10 | [`10. Limitations.md`](10.%20Limitations.md) | Known limitations. |
| 11 | [`11. Assumptions.md`](11.%20Assumptions.md) | Working assumptions. |
| 12 | [`12. Direction.md`](12.%20Direction.md) | Planned future direction. |

## Media

`videos/` holds rendered media referenced by the series. The Discovery Engine
interaction animation, [DE.gif](https://github.com/ActiveInferenceInstitute/Research-Discovery-Engine/releases/download/large-files-v1/DE.gif)
(7.2 MB), is kept out of the repository and attached to the
[`large-files-v1`](https://github.com/ActiveInferenceInstitute/Research-Discovery-Engine/releases/tag/large-files-v1)
release. Restore it to `videos/DE.gif` (gitignored) with
[`scripts/fetch_release_assets.sh`](../scripts/fetch_release_assets.sh), which
checks its SHA-256 against [`videos/release-manifest.tsv`](videos/release-manifest.tsv).

## Related documentation

- [`documentation-index.md`](documentation-index.md) — flat index of every long-lived document.
- [`RUN_GUIDE.md`](RUN_GUIDE.md) — the gate arms and the blocking frontend checks.
- [`GATE_METRICS.md`](GATE_METRICS.md) — generated per-arm measurements.
- [`../DE/docs/README.md`](../DE/docs/README.md) — the frontend's implementation documentation.
- [`../path/README.md`](../path/README.md) — the Python network-analysis pipeline.
- [`../website_explore_the_unknown/README.md`](../website_explore_the_unknown/README.md) — the Next.js site.
- [`../ResNei SDD/resnei.md`](../ResNei%20SDD/resnei.md) — the ResNei software design document.
