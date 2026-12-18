function G = extract_Gfeature(img)
    % EXTRACT_GFEATURE Absolute deviation from the mean green intensity.
    greenChannel = double(img(:, :, 2));
    mean_green = mean(mean(double(greenChannel)));
    G = abs(greenChannel - mean_green);
end
