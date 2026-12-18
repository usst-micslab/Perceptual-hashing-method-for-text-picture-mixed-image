function R = extract_Rfeature(img)
    % EXTRACT_RFEATURE Absolute deviation from the mean red intensity.
    redChannel = double(img(:, :, 1));
    mean_red = mean(mean(double(redChannel)));
    R = abs(redChannel - mean_red);
end
