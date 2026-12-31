# Applied Digital Image Processing

I created this repository to keep the work from my Applied Digital Image Processing course together. It contains our course project and four assignments.

## Automated Crack Segmentation in Concrete Surfaces

I worked on this project with my partner. Inspecting concrete cracks by hand takes a lot of time and labour, and finding cracks early makes them easier to repair. We wanted a program that could find cracks in images of concrete and measure their length and width, as a first step toward automated inspection of buildings and roads.

## What I Implemented

The images were labelled, but they were not clean. Many showed pebbles and stones or other textures that looked like cracks. We first filtered the images, including with a Gaussian filter, to reduce this noise and make the cracks clearer.

My approach used a Frangi filter. In MATLAB, I used `fibermetric` to look for dark, thin, connected lines, because cracks usually appear darker than the surrounding grey concrete due to shadow. The saved script then turns the filtered result into a binary mask and removes small regions. My partner worked on a second approach based on enhancement filters.

## Future Steps

These steps were planned but are not in the saved code:

- **Measurement:** estimate a crack's length from the two farthest points on its outline, and its width in a similar way. Width matters most, since a very wide crack is the more concerning case.
- **Pebble detection:** find pebbles and stones in the image, which matter mainly when they lie inside a crack.
- **Classification:** separate images of cracks in wood from cracks in concrete, and roads from buildings, since some dataset images were mixed or labelled that way.

## What Was Hard

Separating actual cracks from surface texture was the main difficulty. The saved project notes record that the same filter could mark pebbles as cracks on pebble-covered surfaces.

## What I Learned

Looking at the shape of a feature was more useful than relying only on how dark a pixel was. Plain surfaces, textured concrete and other materials also need different handling.

## What I Would Improve

I would combine all the steps into a single script with relative file paths. I would also try grouping several short, nearby lines into one crack, and compare the results against labelled masks using overlap measures such as intersection over union.

## Files

- [proposal](proposal/project-proposal.pdf): our original plan. The proposal mentioned Python; the saved project code is in MATLAB.
- [project/testcode01.mlx](project/testcode01.mlx): MATLAB Live Script with crack detection experiments and a comparison against labelled images.
- [project/classifyImagesByRedLines.m](project/classifyImagesByRedLines.m): sorts processed images by the number of red crack markings.
- [assignments](assignments/):
  - [Assignment 1](assignments/assignment-1/): pixel connectivity and segmentation with thresholding and connected components.
  - [Assignment 2](assignments/assignment-2/): histograms and contrast enhancement.
  - [Assignment 3](assignments/assignment-3/): sharpening, smoothing, denoising and Wiener filtering.
  - [Assignment 4](assignments/assignment-4/): face recognition with PCA and LDA.

## Running the Project

Open the project files in MATLAB with Image Processing Toolbox. Before running, change the image names and the absolute folder paths in the script to locations on your computer. The dataset came from Kaggle and other sources and is not included in this repository.
