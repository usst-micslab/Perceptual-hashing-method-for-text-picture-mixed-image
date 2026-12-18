function distances = Security(imageFile, referenceSeed)
%SECURITY Compare a reference permutation with 1,000 seeded permutations.
%   D = SECURITY(IMAGEFILE, REFERENCESEED) returns distances in seed order.
%   The seed must be an integer between 0 and 2^32-1.
validateattributes(referenceSeed, {'numeric'}, {'scalar','integer','>=',0,'<=',2^32-1});
descriptor = tuwenfenge(imread(imageFile));
previous = rng;
restoreState = onCleanup(@() rng(previous));
rng(referenceSeed, 'v5uniform');
reference = descriptor(randperm(numel(descriptor)));
distances = zeros(1000,1);
for k = 1:1000
    rng(k, 'v5uniform');
    permuted = descriptor(randperm(numel(descriptor)));
    distances(k) = OuShi(reference, permuted);
end
if nargout == 0
    figure;
    plot(1:1000, distances, 'o');
    xlabel('Permutation seed');
    ylabel('Euclidean distance');
end
end
