function I_cs = Ifeature_diff(I1, I2)
    % IFEATURE_DIFF Absolute difference between two intensity maps.
    [m, n] = size(I1);
    I2 = imresize(I2, [m, n], 'nearest');
    I_cs = abs(double(I1) - double(I2));
end
