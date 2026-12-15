% in order to run this script you must have the image processing toolbox
% installed 

% get file
allowedExtensions = {"*.png";"*.jpg"; "*.svg"; "*.jpeg"};
message = "Select an image";
[fileName, location] = uigetfile(allowedExtensions, message);
file = append(location,fileName);

image = imread(file);
imageshow(image);
