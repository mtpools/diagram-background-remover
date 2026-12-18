% in order to run this script you must have the image processing toolbox
% installed 

%%  get file
allowedExtensions = {"*.png";"*.jpg"; "*.jpeg"};
message = "Select an image";
[fileName, location] = uigetfile(allowedExtensions, message);
file = append(location,fileName);
[img, map, alpha] = imread(file);

%% create and apply filters
%{
    Tuning Notes: Larger filterSize seems to give better results,
    with sigma helping to fill in gaps between thick lines
%}
sigma = 1.3;
filterSize = [7,7];
h = fspecial("log", filterSize, sigma);

% img = imsharpen(img);

img = imfilter(img, h);
%%  add alpha layer if it needed
rows = 1;
columns = 2;
if isempty(alpha)
    alpha = zeros(size(img,rows), size(img,columns));
end

%% enhance brightness of image

%% add transparency
imgGrayScale = rgb2gray(img);
alpha(imgGrayScale == 0) = 0;

%% write edited image
imwrite(img, "output.png", Alpha=alpha);

% Alpha is a name value argument when writing




