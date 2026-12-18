# Validation and implementation notes

## Scope

The December 18, 2026 checks used a Windows workstation. MISS_HIT Core 0.9.44 parsed the MATLAB source using its R2021a grammar. GNU Octave 7.2.0 (WebAssembly) ran the numerical routines below with small deterministic matrices. The checks covered the implementation of the calculations. MATLAB and its Computer Vision and Image Processing toolboxes were unavailable on the validation host. The OCR call, complete image-pyramid pipeline and end-to-end demo still require a MATLAB run.

## Checks performed

| Routine | Input and observed result |
| --- | --- |
| `hash_wenzi` | Three boxes on a 400 × 400 page returned 48 values. The first cell contained two boxes with mean width 8 and mean height 7. Empty input produced 48 zeros. |
| `normalizeImg` | `[5 10 15]` mapped to `[0 75 150]`. A constant input mapped to zeros. |
| `OuShi` | A row vector `[0 0]` and a column vector `[3;4]` gave distance 5. |
| `lubangxing` | Two controlled changes at indices 33 and 80 produced distances `[3;0]` for the archived subset and `[3;4]` for the full descriptor. |
| `weiyixing` | Three 80-element descriptors gave `[3;0;3]` on the archived subset and `[5;4;3]` on all columns. |

The local original-image folder contained 1,328 numbered RGB JPEGs. File headers were read for every image and five images (IDs 1, 2, 10, 100 and 1328) were fully decoded using Pillow.

## MATLAB confirmation

Run from the repository root with both toolboxes installed.

```matlab
[d, h1, h2] = demo_saliency();
assert(isequal(size(h1), [1 80]) && isequal(size(h2), [1 80]))
assert(all(isfinite([h1 h2])) && isfinite(d))
assert(OuShi(h1, h1) == 0)
```

The example uses a generated page. OCR output can vary across MATLAB releases and language models.

## Source notes

- The entry point retains the original OCR size filters, 512 × 512 image branch, six scales, and feature ordering. The word-mask bounds are clipped to the page. An empty set of word boxes contributes zeros.
- The private function in `edge_diff.m` now has the same name as its file. Constant feature maps use zero for their normalized response.
- The input arguments of the experiment functions replace machine-specific paths and spreadsheet ranges. The original columns 33–64 are the default for the two comparison routines. The output contains only actual pairs, without the zero padding used for historical spreadsheets.
- The error-rate plot consumes supplied vectors. The permutation function accepts an explicit seed and restores the caller's random state. Auxiliary scratch plots, third-party comparison archives and precomputed spreadsheets stay outside the source tree.
