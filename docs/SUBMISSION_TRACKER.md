# External submission tracker

Submission ledger reconciled 2026-12-10. The current LeanPool import covers fourteen stages. The table records the release separately from each venue’s theorem-level scope.

This ledger separates source publication, immutable preservation, formal
verification, curated listings, and community publicity. A listing is not an
endorsement of the physical interpretation. The fourteen-stage release covers the selected linearized scalar evolution, a finite-mode Schrödinger limit, and smooth-reference convergence over fixed finite times under the assumptions in the [source claim boundary](https://github.com/gpartin/LeanKleinGordonDerivation/blob/78a9d00384fa2c3a601a15416bdefb82ebc98084/docs/CLAIM_BOUNDARY.md).

| Destination | Scope | Status | Last event | Next action | Follow-up date |
| --- | --- | --- | --- | --- | --- |
| Local v40.5 upgrade | Fourteen-stage Klein-Gordon/Schrodinger and general evolution package | PASS; LeanPool-reviewed source synchronized, locally verified, and promoted | Backported reviewed head `b6491d51ad`; `lake build` completed 5,778 jobs and the expanded fourteen-stage release verifier passed with only the allowed kernel axioms | Preserve the reviewed source and verification evidence | Closed |
| Production verification | Fourteen-stage Klein-Gordon/Schrodinger and general evolution package | PASS locally and on public Linux CI | Public [CI run 48360940287](https://github.com/gpartin/LeanKleinGordonDerivation/actions/runs/48360940287) passed the complete release verifier in 2m52s before merge | Require the same green verifier before any future release tag | Ongoing |
| [GitHub release](https://github.com/gpartin/LeanKleinGordonDerivation/releases/tag/v0.14.0-research) | Fourteen-stage package | Published | Reviewed revision `78a9d00384fa2c3a601a15416bdefb82ebc98084`. The attached source ZIP has SHA-256 `3beba5cb15ca89fed0d5c0f3e15e6b2a6028eb63acf238f58aaa50ade4b0561d`. | Preserve the release. | Closed |
| [Zenodo software DOI](https://doi.org/10.5281/zenodo.25065560) | Fourteen-stage source ZIP | Published | Version 0.14.0-research was published on December 10 under [the same concept DOI](https://doi.org/10.5281/zenodo.24287569). The [November version](https://doi.org/10.5281/zenodo.24287570) remains citable. | None. | Closed |
| [Software Heritage 2747766](https://archive.softwareheritage.org/api/1/origin/save/2747766/) | Full Git history and fourteen-stage tag | Archived, full visit | Verified that `refs/tags/v0.14.0-research` points to the reviewed release revision in [snapshot 94f5620](https://archive.softwareheritage.org/swh:1:snp:94f5620b8a98b94be57c17812c3bd80ac5341a82/). Earlier save 2656289 preserves the November source. | None. | Closed |
| [Palomar](https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/48611345784) | C19 isotropy and quartic symbol error | Intake received, verifier passed | Retry succeeded for `957ed546c7d6de1c88dc82eb6ce85d9c3124ee9d`, comparator.json, intake `sydgho4swdow`. | Await private editorial disposition. | On review |
| [Lax `lax-161794`](https://laxarchive.org/lax-161794/) | Bounded C19 isotropy/error theorem | Permanently registered; immutable and citable | G. D. Partin explicitly approved irreversible registration on 2026-11-17. Lax permanently registered the validated source commit `d216e639e4f9dfec6806c2cd64fab5bd2a0722c0`; [registration workflow 44095220144](https://github.com/lax-archive/lax/actions/runs/44095220144) completed successfully, while [control issue #229](https://github.com/lax-archive/lax/issues/229) preserves submission provenance | None; cite as `\cite{lax-161794}` and publish a new concept only for a materially different formal result | Closed |
| [Lax draft 853056](https://laxarchive.org/lax-853056/) | Stage 12 finite-time error envelope | Validated draft published | The local inspector found one concept and one proof at `ac5e72d76c52c776151be749f0fff23390996bdc`. The [official rebuild](https://github.com/lax-archive/lax/actions/runs/48614353279) passed and the [archive receipt](https://github.com/lax-archive/lax/issues/249#issuecomment-7596052913) identifies archive commit `acc7faf560b8e7988a74dc966209ed1fa211dc93`. | Permanent registration is a separate author decision. | On author decision |
| [Lemmata #21](https://github.com/ZIB-IOL/lemmata/pull/21) and [#308](https://github.com/ZIB-IOL/lemmata/pull/308) | Published C19 symbol theorem and release reference | Original entry merged. Updated source link submitted. | #308 explains its use in the fourteen-stage development. | Await listing update. | On review |
| [VibeRegistry #16](https://github.com/GasStationManager/VibeRegistry/pull/16) | C19 symbol results and Stage 14 sitewise phase convergence lemma | Updated open PR | Head `afe18d371ea2` pins the reviewed fourteen-stage release, upgrades to Lean 4.36, and adds a comparator specification for the vanishing uniform phase-error implication. | Await independent verification. | On review |
| [LeanPool PR 1264](https://github.com/LeanPool/lean-pool/pull/1264) | Fourteen-stage package with general smooth-reference evolution convergence | MERGED | Vilin97 merged reviewed head `b6491d51ad` as LeanPool commit `642b568b379c` on 2026-12-09 after hosted checks passed and both blocking findings were resolved | Keep the public source synchronized with source-level review changes; do not treat archive acceptance as validation of the physical framework | Closed |
| [Best-of-Lean4 #302](https://github.com/34j/best-of-lean4/pull/302) | Project listing | Updated open PR | Head `3715aabedd12` links the fourteen-stage release and names finite-time convergence. | Await directory review. | On review |
| [Formalization Corpus #9](https://github.com/dzackgarza/formalization-corpus/issues/9#issuecomment-7595514065) | Project indexing | Updated consolidated lead | Sent the archived fourteen-stage revision and LeanPool decision in the existing thread. | Await curator decision. | On review |
| Project Intentions | Community coordination | Manual-only; not submitted | No Klein–Gordon issue found | G. D. Partin must personally write any community post | Manual |
| [Constraint Systems Institute](https://constraintsystemsinstitute.org/lean/) | Beyond AASC project listing | Earlier listing confirmed. Update sent. | Emailed the same catalogue contact the new release, convergence scope and preservation link. Sent December 10. | Await catalogue update. | On review |
| Lean Zulip | Community publicity | Excluded | Existing instruction excludes Zulip after the prior moderation event | Do not post | Closed |

## Coverage outside the project tracker

No Press Release Network or PRLog submission receipt for Klein–Gordon was located. Dirac publicity and the C19 editorial exchange belong to their respective projects.

## Update rule

For every status change, update the status, last event, next action, and
follow-up date in this file. Preserve failed, blocked, or incomplete
submissions as such; do not convert a draft, intake, listing, announcement,
or passing workflow into acceptance or endorsement.
