function distances = weiyixing(hashes, columns)
%WEIYIXING Compare each distinct pair of descriptor rows once.
%   Output order is (1,2), (1,3), ..., (2,3), ... , (N-1,N).
%   The archived comparison uses columns 33:64. Pass 1:80 for the full hash.
validateattributes(hashes, {'numeric'}, {'2d','nonempty','real','finite'});
if nargin < 2
    columns = 33:64;
end
hashes = hashes(:,columns);
count = size(hashes,1);
distances = zeros(count*(count-1)/2,1);
offset = 0;
for i = 1:count-1
    delta = bsxfun(@minus, double(hashes(i+1:end,:)), double(hashes(i,:)));
    distances(offset+(1:count-i)) = sqrt(sum(delta.^2,2));
    offset = offset + count - i;
end
end
