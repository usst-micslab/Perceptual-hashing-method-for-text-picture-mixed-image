function distances = lubangxing(reference, query, columns)
%LUBANGXING Compare corresponding rows of two descriptor matrices.
%   Each row must refer to the same page in both inputs. The archived
%   experiment uses columns 33:64. Pass 1:80 to compare all features.
if nargin < 3
    columns = 33:64;
end
if ~isequal(size(reference),size(query))
    error('TPMI:PairSize', 'Reference and query matrices must have equal sizes.');
end
distances = zeros(size(reference,1),1);
for i = 1:size(reference,1)
    distances(i) = OuShi(reference(i,columns),query(i,columns));
end
end
