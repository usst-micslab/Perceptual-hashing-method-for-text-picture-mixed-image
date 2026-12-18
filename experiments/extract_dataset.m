function hashes = extract_dataset(folder, ids, extension)
%EXTRACT_DATASET Extract one descriptor per numbered RGB image.
%   H = EXTRACT_DATASET(FOLDER, IDS) reads <id>.jpg in the order of IDS.
%   H = EXTRACT_DATASET(FOLDER, IDS, '.tif') selects a different extension.
if nargin < 3
    extension = '.jpg';
end
validateattributes(ids, {'numeric'}, {'vector','nonempty','integer','positive','finite'});
hashes = zeros(numel(ids), 80);
for i = 1:numel(ids)
    file = fullfile(folder, [num2str(ids(i)), char(extension)]);
    descriptor = tuwenfenge(imread(file));
    hashes(i,:) = descriptor(:).';
end
end
