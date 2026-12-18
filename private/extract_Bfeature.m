function B = extract_Bfeature(img)
    % EXTRACT_BFEATURE Absolute deviation from the mean blue intensity.
    blueChannel = double(img(:, :, 3));
    mean_blue = mean(mean(double(blueChannel)));
    B = abs(blueChannel - mean_blue);
end
