function ocs = edge_diff(oc, os)
    % EDGE_DIFF Compare gradient maps at the finer scale.
    [m, n] = size(oc);
    os = imresize(os, [m, n], 'nearest');
    ocs = abs(oc - os);
end
