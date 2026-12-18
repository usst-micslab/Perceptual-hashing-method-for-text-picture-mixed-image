function hash = tuwenfenge(img)
%TUWENFENGE Compute the 1-by-80 descriptor of a text-picture mixed image.
%   H = TUWENFENGE(IMG) accepts a uint8 RGB image. Elements 1:32 describe
%   the masked image. Elements 33:80 describe the layout of retained words.
%   See also DEMO_SALIENCY, OUSHI.
validateattributes(img, {'uint8'}, {'nonempty','nonsparse','3d'}, mfilename, 'img');
if size(img, 3) ~= 3
    error('TPMI:ExpectedRGB', 'Supply a uint8 RGB image with three channels.');
end

imageSize = size(img);
results = ocr(img);
boxes = results.WordBoundingBoxes;
if isempty(boxes)
    boxes = zeros(0, 4);
end
% Keep the original size thresholds and upper-left grid assignment.
wide = boxes(:,3) < imageSize(1)*0.15 & boxes(:,4) < imageSize(2)*0.04;
tall = boxes(:,3) < imageSize(1)*0.04 & boxes(:,4) < imageSize(2)*0.15;
boxes = boxes(wide | tall, :);

picture = img;
for i = 1:size(boxes,1)
    x1 = max(1, round(boxes(i,1)));
    y1 = max(1, round(boxes(i,2)));
    x2 = min(imageSize(2), round(boxes(i,1) + boxes(i,3)));
    y2 = min(imageSize(1), round(boxes(i,2) + boxes(i,4)));
    picture(y1:y2, x1:x2, :) = 255;
end
picture = imresize(picture, [512 512], 'bilinear');
picture = imgaussfilt(picture, 0.5);
textFeatures = hash_wenzi(boxes, imageSize);
imageFeatures = gaosijinzita(picture);
hash = [imageFeatures; textFeatures].';
end
