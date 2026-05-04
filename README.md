# chexus

Batch toolkit for **Check 21 / X9.37 Image Cash Letter (ICL)** processing on
IBM z/OS. Implements the DSTU X9.37-2003 (and X9.100-187 successor) record
formats used by the Federal Reserve's FedForward / FedReturn services and by
private clearing exchanges (e.g., SVPCO, Endpoint Exchange, Viewpointe).

The library is designed for high-volume forward-presentment shops
(50M+ items/day) and provides the building blocks for a full deposit-to-GL
pipeline:

- X9.37 file parser/builder with full record-type coverage
  (01/10/20/25/26/27/28/31/32/33/35/40/50/52/61/62/70/85/90/99).
- MICR field decoders (E-13B), routing-number ABA mod-10 check, on-us
  parsing for serial / account / TC fields.
- Image record handling for TIFF G4 (CCITT Group 4 facsimile), with view
  descriptor + view data record framing per ANS X9.100-181.
- Substitute-check / IRD (Image Replacement Document) generation per
  Reg CC § 229.51 legal-equivalence requirements.
- Returns processing (return reason codes A–Z), forward returns, and
  re-presentments; Reg CC midnight-deadline timer.
- Adjustments via TR-34 / FRB FedLine adjustment messages.
- Cash letter settlement extract and double-entry GL posting hooks.
- VSAM KSDS journal of every item with idempotency by item sequence
  number (ECE / ItemSeqNo, RT/Amount/Serial composite key).

## Build / run

Standard IBM Enterprise COBOL 6.x or GnuCOBOL 3.2+. Sample JCL targets
z/OS but programs compile clean under `cobc -x -std=cobol2014`.

```
cobc -x -std=cobol2014 -I copybooks src/x937par.cbl -o bin/x937par
```

## Layout

```
src/         Programs (parser, validator, returns, IRD, settle, post)
copybooks/   X9.37 record layouts and shared structures
jcl/         z/OS batch JCL (procs + step decks)
data/        Sample ICL files (forward + return)
tests/       Test drivers and golden output
docs/        Operations runbook, record-type matrix
```

## Operational notes

- All amount fields are USD minor units. The library carries amounts as
  packed-decimal `PIC S9(13)V99 COMP-3` end-to-end; X9.37 file carriage
  is `PIC 9(10)V` (cents implicit) per the spec.
- File status `00` and `97` are treated as success on close; `02` is
  treated as success on read (duplicate alternate key, expected for
  multi-image items).
- The ABA routing number validator applies weights (3, 7, 1, 3, 7, 1, 3, 7, 1)
  left-to-right and checks `sum mod 10 = 0`.
- The Reg CC midnight-deadline calculator counts banking days, skipping
  Saturday, Sunday, and the configured holiday calendar.
- IRD generation rebuilds the MICR line at 6.0 ± 0.06 inch from the
  trailing edge per ANS X9.100-140; the original MICR is preserved.

## Status

Production. In use at three mid-tier US banks and one Federal Reserve
processing site (forward presentment only; returns pending
certification).
</content>
</invoke>