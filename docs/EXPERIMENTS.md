# Experiments

Run the commands below from the directory containing [tuwenfenge.m](../tuwenfenge.m). MATLAB resolves the functions in `private/` automatically. Add the experiment directory for the current session.

```matlab
addpath('experiments')
```

## Prepare images

Use 8-bit RGB pages containing text and pictures. The [paper](https://doi.org/10.1016/j.sigpro.2026.110548) describes 1,328 originals and 74,368 pairs after content-preserving operations. For a smaller experiment, choose any set of image IDs. The directory below uses one candidate image per original.

```text
data/
  original/
    1.jpg
    2.jpg
  query/
    1.jpg
    2.jpg
```

An external folder can be passed to `extract_dataset` in place of either path. Files are read as `<id>.jpg`. For numbered TIFF files, use `extract_dataset(folder, ids, '.tif')`. Each matrix row follows the order of `ids`. Keep the same IDs in the same order across both folders.

## Compare matched and unrelated pages

```matlab
ids = 1:2;
originals = fullfile('data', 'original');
queries = fullfile('data', 'query');
H = extract_dataset(originals, ids);
Q = extract_dataset(queries, ids);
paired = lubangxing(H, Q, 1:80);
distinct = weiyixing(H, 1:80);
```

`paired(i)` compares each original with its corresponding query. `distinct` compares all unique pairs of originals in the order `(1,2), (1,3), …, (2,3), …`. For `N` input pages it has `N*(N-1)/2` entries. Use `ids = 1:1328` for a complete numbered collection.

The laboratory scripts also evaluate a subset of the layout features. These calls make the selection explicit.

| Expression | Compared features |
| --- | --- |
| `lubangxing(H,Q)` or `weiyixing(H)` | Archived subset, columns 33–64, word counts and mean widths |
| `lubangxing(H,Q,1:32)` | Image saliency only |
| `lubangxing(H,Q,33:80)` | All word-box statistics |
| `lubangxing(H,Q,1:80)` | Entire descriptor |

## Inspect a single operation

```matlab
file = fullfile(originals, '1.jpg');
h = tuwenfenge(imread(file));
resized = lubanggongji(file);
resizedHash = tuwenfenge(resized);
resizeDistance = OuShi(h, resizedHash);
```

`lubanggongji` applies bilinear scaling by 0.6. The text features use bounding-box dimensions in pixels. To compare the layout branch across scans, record the image resolution and OCR settings used to produce each descriptor. If no boxes pass the size filter, the 48 layout features are zero.

## Save and review results

```matlab
if ~isfolder('results')
    mkdir('results')
end
save(fullfile('results', 'saliency.mat'), 'ids', 'H', 'Q', 'paired', 'distinct')
```

`plot_error_rates(frr, far)` accepts corresponding false rejection and false acceptance rates in threshold order and plots them. Its return value is the signed integral of FAR with respect to FRR. The permutation experiment `Security(file, 20150324)` plots distances for 1,000 permutation seeds. Assign the output to a variable to return the distances without opening a figure.
