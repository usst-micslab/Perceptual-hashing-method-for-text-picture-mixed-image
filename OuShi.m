function dist = OuShi(x, y)
%OUSHI Euclidean distance between two descriptor vectors of equal length.
%   Row and column vectors are accepted. Each element represents one feature.
validateattributes(x, {'numeric'}, {'vector','real','finite','nonempty'}, mfilename, 'x');
validateattributes(y, {'numeric'}, {'vector','real','finite','nonempty'}, mfilename, 'y');
if numel(x) ~= numel(y)
    error('TPMI:SizeMismatch', 'The two descriptors must have the same length.');
end
delta = double(x(:)) - double(y(:));
dist = sqrt(sum(delta .* delta));
end
