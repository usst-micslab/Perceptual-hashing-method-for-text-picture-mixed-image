function wenzi = hash_wenzi(boxes, imageSize)
    % HASH_WENZI Count word boxes and average their dimensions on a 4-by-4 grid.
    blockSizeX = imageSize(2) / 4;
    blockSizeY = imageSize(1) / 4;
    boxWidth = zeros(4, 4);
    numbers = zeros(4, 4);
    height = zeros(4, 4);
    for i = 1:4
        for j = 1:4
            x1 = (j - 1) * blockSizeX;
            x2 = j * blockSizeX;
            y1 = (i - 1) * blockSizeY;
            y2 = i * blockSizeY;
            for a = 1:size(boxes, 1)
                if (boxes(a, 1) <= x2) && (boxes(a, 1) > x1) && (boxes(a, 2) <= y2) && (boxes(a, 2) > y1)
                    boxWidth(i, j) = boxes(a, 3) + boxWidth(i, j);
                    height(i, j) = boxes(a, 4) + height(i, j);
                    numbers(i, j) = numbers(i, j) + 1;
                end
            end
            if numbers(i, j) ~= 0
                boxWidth(i, j) = boxWidth(i, j) / numbers(i, j);
                height(i, j) = height(i, j) / numbers(i, j);
            end
        end
    end
    wenzi = [numbers(:); boxWidth(:); height(:)];
end
