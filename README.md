# Perceptual hashing method for text-picture mixed image based on saliency feature and statistical feature

**Fang Cao, Xinluo Chen, Xinran Li, Yuanding Zhou, Heng Yao, and Chuan Qin**  
*Signal Processing*, volume 244, article 110548, July 2026

[Paper](https://doi.org/10.1016/j.sigpro.2026.110548) · [MATLAB demo](demo_saliency.m) · [Experiment guide](docs/EXPERIMENTS.md) · [Citation](#citation)

This MATLAB implementation compares pages that combine pictures and text. It represents each page with **80 numerical features**. The first 32 describe the visual content after masking detected words. The remaining 48 describe where word boxes appear and how large they are. This separation lets you examine which part of a page contributed to a change in its perceptual hash.

## Quick start

Open the repository root as the **Current Folder** in MATLAB. The example generates a page containing a color map and captions, resizes it to 60% of its original dimensions, and compares the two images. It runs without an external dataset.

```matlab
[d, h1, h2] = demo_saliency();
size(h1)                % 1 by 80
OuShi(h1, h1)           % 0
```

To compare your own pages, put two RGB images under `data/` and pass their paths to the same function.

```matlab
reference = fullfile('data', 'reference.jpg');
candidate = fullfile('data', 'candidate.jpg');
[d, h1, h2] = demo_saliency(reference, candidate);
```

The first output is the Euclidean distance between the complete descriptors. Smaller values indicate closer feature vectors. The two descriptors are also returned so you can inspect each feature group independently.

## MATLAB requirements

| Component | Role |
| --- | --- |
| MATLAB | Array operations, image input, and distance calculations |
| Image Processing Toolbox | Filtering, resizing, grayscale conversion, and image-pyramid operations |
| Computer Vision Toolbox | [Word bounding boxes from OCR](https://www.mathworks.com/help/vision/ref/ocr.html) and [text rendering](https://www.mathworks.com/help/vision/ref/inserttext.html) in the demo |

Run `ver` in the Command Window to list installed products. The extractor accepts an `H × W × 3` array of class `uint8`. For a grayscale page `gray`, use `repmat(gray, [1 1 3])` after converting it to `uint8`. The extractor uses word locations and dimensions from MATLAB OCR. The recognized strings do not enter the descriptor.

## How the descriptor is formed

```mermaid
flowchart LR
    A[RGB page] --> B[Locate word boxes]
    B --> C[Mask text regions]
    B --> D[Group boxes on a 4 × 4 grid]
    C --> E[Pool saliency on an 8 × 4 grid]
    E --> F[32 image features]
    D --> G[48 layout features]
    F --> H[80 values]
    G --> H
```

The image branch resizes the masked page to 512 × 512 pixels. It compares intensity, color, and edge responses across six pyramid levels. The text branch assigns each retained box to a cell using its upper-left corner. Both branches flatten their grids in MATLAB column-major order.

| MATLAB indices | Feature group | Values |
| --- | --- | ---: |
| `1:32` | Mean saliency in each image cell | 32 |
| `33:48` | Word-box counts per text cell | 16 |
| `49:64` | Mean word-box width in pixels | 16 |
| `65:80` | Mean word-box height in pixels | 16 |

You can extract a single hash with `h = tuwenfenge(imread(reference))`. For a pair, the following commands separate the visual and layout contributions.

```matlab
imageDistance = OuShi(h1(1:32), h2(1:32));
layoutDistance = OuShi(h1(33:80), h2(33:80));
```

The two groups use different units. In particular, resizing a page can change the word-box dimensions even when the text remains legible. Compare distances using the same feature subset and preprocessing settings throughout an experiment.

## Dataset and experiments

The paper describes a TPMI collection of 1,328 original images. For a local collection, use numbered files such as `data/original/1.jpg` and `data/original/2.jpg`. Matching pages in `data/query/` must have the same identifiers. You can also pass an external directory directly.

```matlab
addpath('experiments')
ids = 1:2;
H = extract_dataset(fullfile('data', 'original'), ids);
D = weiyixing(H, 1:80);
```

Each row of `H` corresponds to one image ID in the requested order. `D` contains one distance per distinct pair. For the archived text-feature comparison, use `weiyixing(H)`, which selects columns `33:64`. The [experiment guide](docs/EXPERIMENTS.md) covers aligned image pairs, the original feature selection, and saving results.

## Repository layout

| File or directory | Purpose |
| --- | --- |
| [demo_saliency.m](demo_saliency.m) | Self-contained example and two-file interface |
| [tuwenfenge.m](tuwenfenge.m) | Word localization, masking, and descriptor assembly |
| [private/gaosijinzita.m](private/gaosijinzita.m) | Multi-scale saliency and spatial pooling |
| [private/hash_wenzi.m](private/hash_wenzi.m) | Word-box statistics |
| [OuShi.m](OuShi.m) | Euclidean distance for row or column vectors |
| [experiments/](experiments/) | Batch extraction, pairwise comparisons, and evaluation routines |

## Citation

```bibtex
@article{cao2026tpmi,
  author  = {Cao, Fang and Chen, Xinluo and Li, Xinran and Zhou, Yuanding and Yao, Heng and Qin, Chuan},
  title   = {Perceptual hashing method for text-picture mixed image based on saliency feature and statistical feature},
  journal = {Signal Processing},
  volume  = {244},
  pages   = {110548},
  year    = {2026},
  doi     = {10.1016/j.sigpro.2026.110548}
}
```
