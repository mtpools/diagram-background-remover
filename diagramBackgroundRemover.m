% in order to run this script you must have the image processing toolbox
% installed 

% get file
allowedExtensions = {"*.png";"*.jpg"; "*.jpeg"};
message = "Select an image";
[fileName, location] = uigetfile(allowedExtensions, message);
file = append(location,fileName);
[img, map, alpha] = imread(file);


%{
    Tuning Notes: Larger filterSize seems to give better results,
    with sigma helping to fill in gaps between thick lines
%}
sigma = 1.3;
filterSize = [8,8];
h = fspecial("log", filterSize, sigma);

% should I just flatten images to black and white for the sake of
% simplicity? And then enhance the detected edges

out = imfilter(img,h);

imshow(out);

% Alpha is a name value argument when writing




