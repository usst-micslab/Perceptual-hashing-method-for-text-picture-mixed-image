function gradientMagnitude = extract_Lfeature(img)
    % EXTRACT_LFEATURE Rounded magnitude of the Sobel response.
    grayImage = rgb2gray(img);
    sobelKernelX = [-1 0 1; -2 0 2; -1 0 1];
    sobelKernelY = [-1 -2 -1; 0 0 0; 1 2 1];
    gradientX = imfilter(double(grayImage), sobelKernelX, 'conv', 'replicate');
    gradientY = imfilter(double(grayImage), sobelKernelY, 'conv', 'replicate');
    gradientMagnitude = round(sqrt(gradientX.^2 + gradientY.^2));
end
