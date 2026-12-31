function classifyImagesByRedLines(inputDir, outputParentDir)
% CLASSIFYIMAGESBYREDLINES Traverses images, counts distinct red lines 
% (cracks), and moves them into classified folders.
%
%   Usage: classifyImagesByRedLines('InputImages', 'ClassifiedImages');
%
%   inputDir: The directory containing the images to be classified.
%   outputParentDir: The directory where the classification folders 
%                    (1_Red_Line, 2_Red_Lines, etc.) will be created.

    % --- Configuration ---
    % Minimum area (in pixels) for a connected red component to be 
    % considered a 'crack line'. Adjust this value based on image size.
    MIN_AREA_THRESHOLD = 50; 
    
    % --- Setup ---
    if ~exist(inputDir, 'dir')
        error('Input directory not found: %s', inputDir);
    end
    
    % Create the output parent directory
    if ~exist(outputParentDir, 'dir')
        mkdir(outputParentDir);
    end
    
    % Define the target folders and create them
    folders = cell(1, 6);
    for i = 1:5
        folders{i} = fullfile(outputParentDir, sprintf('%d_Red_Line%s', i, ifelse(i > 1, 's', '')));
        if ~exist(folders{i}, 'dir'), mkdir(folders{i}); end
    end
    folders{6} = fullfile(outputParentDir, 'Other_Counts');
    if ~exist(folders{6}, 'dir'), mkdir(folders{6}); end
    
    % Get list of supported image files
    fileList = dir(fullfile(inputDir, '*.jpg'));
    fileList = [fileList; dir(fullfile(inputDir, '*.png'))];
    fileList = [fileList; dir(fullfile(inputDir, '*.jpeg'))];
    
    fprintf('Starting classification for images in: %s\n', inputDir);
    
    % --- Image Processing Loop ---
    for i = 1:length(fileList)
        filename = fileList(i).name;
        filePath = fullfile(inputDir, filename);
        
        try
            img = imread(filePath);
            
            % 1. Convert to HSV (Hue, Saturation, Value) color space
            hsv = rgb2hsv(img);
            H = hsv(:,:,1); % Hue channel
            
            % 2. Create a Binary Mask for Red Color
            % Red color has low Hue values (near 0) and high Hue values (near 1)
            % This example uses a general red range for H: [0 to 0.05] and [0.95 to 1]
            redMask = (H < 0.05 | H > 0.95);
            
            % Optional: Refine the mask using saturation and value 
            % (e.g., to ensure it's not a dark/grayish red)
            S = hsv(:,:,2);
            V = hsv(:,:,3);
            redMask = redMask & (S > 0.4) & (V > 0.4); 
            
            % 3. Clean up the mask using morphological operations
            % imopen (opening) removes small noisy dots and isolates objects
            cleanMask = imopen(redMask, strel('disk', 2)); % 2 is the structuring element size
            
            % 4. Find connected components (distinct red lines)
            cc = bwconncomp(cleanMask); % Finds all connected groups of red pixels
            
            % 5. Filter and Count Components based on minimum area
            count = 0;
            for j = 1:cc.NumObjects
                % Find the indices and calculate the area of the current component
                componentIndices = cc.PixelIdxList{j};
                componentArea = length(componentIndices);
                
                if componentArea >= MIN_AREA_THRESHOLD
                    count = count + 1;
                end
            end
            
            % 6. Determine Target Folder
            if count >= 1 && count <= 5
                targetFolder = folders{count};
            else
                targetFolder = folders{6}; % Other_Counts
            end
            
            % 7. Move the file
            targetPath = fullfile(targetFolder, filename);
            movefile(filePath, targetPath);
            
            fprintf('  Moved ''%s'' (Lines: %d) to %s\n', filename, count, targetFolder);
            
        catch ME
            fprintf('Error processing file %s: %s\n', filename, ME.message);
        end
    end
    
    fprintf('\nClassification complete. Processed %d files.\n', length(fileList));

end

% Helper function for conditional string (like Python's ternary operator)
function out = ifelse(condition, trueVal, falseVal)
    if condition
        out = trueVal;
    else
        out = falseVal;
    end
end