function RGBY = RGBfeature_diff(R1, R2)
    % RGBFEATURE_DIFF Absolute difference between two color maps.
    [m, n] = size(R1);
    R2 = imresize(R2, [m, n], 'nearest');
    RGBY = abs(double(R1) - double(R2));
end
