function output = lubanggongji(imageFile)
%LUBANGGONGJI Resize the RGB image using the archived scale factor.
output = imresize(imread(imageFile), 0.6, 'bilinear');
end
