function hash = gaosijinzita(img1)
    % GAOSIJINZITA Pool the intensity, color and gradient saliency maps into 32 values.
    [m, n, ~] = size(img1);
    w = fspecial('gaussian', 1);
    img2 = imresize(imfilter(img1, w), [m / 2 n / 2]);
    img3 = imresize(imfilter(img2, w), [m / 4 n / 4]);
    img4 = imresize(imfilter(img3, w), [m / 8 n / 8]);
    img5 = imresize(imfilter(img4, w), [m / 16 n / 16]);
    img6 = imresize(imfilter(img5, w), [m / 32 n / 32]);

    % Extract the five feature channels at all six scales.
    I1 = extract_Ifeature(img1);
    I2 = extract_Ifeature(img2);
    I3 = extract_Ifeature(img3);
    I4 = extract_Ifeature(img4);
    I5 = extract_Ifeature(img5);
    I6 = extract_Ifeature(img6);
    R1 = extract_Rfeature(img1);
    R2 = extract_Rfeature(img2);
    R3 = extract_Rfeature(img3);
    R4 = extract_Rfeature(img4);
    R5 = extract_Rfeature(img5);
    R6 = extract_Rfeature(img6);
    G1 = extract_Gfeature(img1);
    G2 = extract_Gfeature(img2);
    G3 = extract_Gfeature(img3);
    G4 = extract_Gfeature(img4);
    G5 = extract_Gfeature(img5);
    G6 = extract_Gfeature(img6);
    B1 = extract_Bfeature(img1);
    B2 = extract_Bfeature(img2);
    B3 = extract_Bfeature(img3);
    B4 = extract_Bfeature(img4);
    B5 = extract_Bfeature(img5);
    B6 = extract_Bfeature(img6);
    edgeimg1 = extract_Lfeature(img1);
    edgeimg2 = extract_Lfeature(img2);
    edgeimg3 = extract_Lfeature(img3);
    edgeimg4 = extract_Lfeature(img4);
    edgeimg5 = extract_Lfeature(img5);
    edgeimg6 = extract_Lfeature(img6);

    % Compare scales (1,4), (2,5) and (3,6).
    I_1_4 = double(Ifeature_diff(I1, I4));
    I_2_5 = double(Ifeature_diff(I2, I5));
    I_3_6 = double(Ifeature_diff(I3, I6));
    R_1_4 = double(RGBfeature_diff(R1, R4));
    R_2_5 = double(RGBfeature_diff(R2, R5));
    R_3_6 = double(RGBfeature_diff(R3, R6));
    G_1_4 = double(RGBfeature_diff(G1, G4));
    G_2_5 = double(RGBfeature_diff(G2, G5));
    G_3_6 = double(RGBfeature_diff(G3, G6));
    B_1_4 = double(RGBfeature_diff(B1, B4));
    B_2_5 = double(RGBfeature_diff(B2, B5));
    B_3_6 = double(RGBfeature_diff(B3, B6));
    L_1_4 = double(edge_diff(edgeimg1, edgeimg4));
    L_2_5 = double(edge_diff(edgeimg2, edgeimg5));
    L_3_6 = double(edge_diff(edgeimg3, edgeimg6));
    I_1_4 = normalizeImg(I_1_4);
    I_2_5 = normalizeImg(I_2_5);
    I_3_6 = normalizeImg(I_3_6);
    R_1_4 = normalizeImg(R_1_4);
    R_2_5 = normalizeImg(R_2_5);
    R_3_6 = normalizeImg(R_3_6);
    G_1_4 = normalizeImg(G_1_4);
    G_2_5 = normalizeImg(G_2_5);
    G_3_6 = normalizeImg(G_3_6);
    B_1_4 = normalizeImg(B_1_4);
    B_2_5 = normalizeImg(B_2_5);
    B_3_6 = normalizeImg(B_3_6);
    L_1_4 = normalizeImg(L_1_4);
    L_2_5 = normalizeImg(L_2_5);
    L_3_6 = normalizeImg(L_3_6);

    % Upsample and combine the three scales for each feature family.
    I_c1 = I_1_4;
    I_c2 = I_2_5;
    I_c3 = I_3_6;
    I_c2 = imresize(I_c2, size(I_c1), 'nearest');
    I_c3 = imresize(I_c3, size(I_c1), 'nearest');
    I = normalizeImg(I_c1 + I_c2 + I_c3);
    c1 = R_1_4 + G_1_4 + B_1_4;
    c2 = R_2_5 + G_2_5 + B_2_5;
    c3 = R_3_6 + G_3_6 + B_3_6;
    c2 = imresize(c2, size(c1), 'nearest');
    c3 = imresize(c3, size(c1), 'nearest');
    C = normalizeImg(c1 + c2 + c3);
    L1 = L_1_4;
    L2 = L_2_5;
    L3 = L_3_6;
    L2 = imresize(L2, size(L1), 'nearest');
    L3 = imresize(L3, size(L1), 'nearest');
    L = normalizeImg(L1 + L2 + L3);
    S = (double(I) + double(L) + double(C)) ./ 3;

    % Pool 64-by-128 pixel cells in column-major order.
    hash = zeros(8, 4);
    subregion_size_h = 64;
    subregion_size_l = 128;
    for i = 1:8
        for j = 1:4
            row_start = (i - 1) * subregion_size_h + 1;
            row_end = i * subregion_size_h;
            col_start = (j - 1) * subregion_size_l + 1;
            col_end = j * subregion_size_l;
            hash(i, j) = mean(mean(S(row_start:row_end, col_start:col_end)));
        end
    end
    hash = reshape(hash, [], 1);
end
