function [distance, referenceHash, queryHash] = demo_saliency(referenceFile, queryFile)
%DEMO_SALIENCY Compare a pair of text-picture mixed images.
%   DEMO_SALIENCY uses a generated example page and its resized copy.
%   DEMO_SALIENCY(FILE) uses an RGB image and its resized copy.
%   [D, H1, H2] = DEMO_SALIENCY(FILE1, FILE2) compares two RGB images.
%   See also TUWENFENGE, OUSHI.
if nargin == 0
    reference = samplePage();
else
    reference = imread(referenceFile);
end
if nargin < 2
    query = imresize(reference, 0.6, 'bilinear');
else
    query = imread(queryFile);
end

referenceHash = tuwenfenge(reference);
queryHash = tuwenfenge(query);
assert(isequal(size(referenceHash), [1 80]) && isequal(size(queryHash), [1 80]), ...
    'TPMI:DescriptorSize', 'Unexpected descriptor dimensions.');
distance = OuShi(referenceHash, queryHash);
fprintf('Descriptor size: %d x %d\n', size(referenceHash,1), size(referenceHash,2));
fprintf('Euclidean distance: %.6f\n', distance);
end

function page = samplePage()
% Draw a deterministic mixed-content page without downloading an image.
page = repmat(uint8(255), 840, 900, 3);
field = peaks(440);
field = (field - min(field(:))) / (max(field(:)) - min(field(:)));
page(201:640,231:670,:) = im2uint8(ind2rgb(uint8(255*field), parula(256)));
page = insertText(page, [60 50], 'Terrain study', 'FontSize', 36, 'BoxOpacity', 0);
page = insertText(page, [60 116], 'Figure 1. Elevation across the survey area', ...
    'FontSize', 21, 'BoxOpacity', 0);
page = insertText(page, [60 700], 'Blue marks the valleys. Yellow marks the peaks.', ...
    'FontSize', 21, 'BoxOpacity', 0);
page = insertText(page, [60 750], 'Sample grid     440 by 440     Section 03', ...
    'FontSize', 20, 'BoxOpacity', 0);
end
