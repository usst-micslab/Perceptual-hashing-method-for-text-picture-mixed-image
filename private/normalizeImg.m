function normalized_A = normalizeImg(A)
    % NORMALIZEIMG Map the dynamic range of a feature map to [0, 150].
    min_val = min(A(:));
    max_val = max(A(:));
    if max_val == min_val
        normalized_A = zeros(size(A));
        return
    end
    normalized_A = 150 * (A - min_val) / (max_val - min_val);
    normalized_A = double(normalized_A);
end
