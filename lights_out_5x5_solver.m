function lights_out_5x5_solver()
    % Initial 5x5 board: 1 = ON, 0 = OFF
    initial = [
        1 0 1 0 1
        0 1 0 1 0
        1 0 1 0 1
        0 1 0 1 0
        1 0 1 0 1
        ];

    fprintf('Initial Board:\n');
    disp(initial);

    % Try all 2^5 = 32 press combinations for the first row
    for p = 0:31
        press = zeros(5, 5);
        press(1, :) = de2bi(p, 5, 'right-msb');

        board = initial;
        board = apply_press_matrix(board, press);

        % Light chasing: for each row, press below lit cells
        for i = 1:4
            for j = 1:5
                if board(i, j)
                    press(i + 1, j) = 1;
                    board = toggle(board, i + 1, j);
                end
            end
        end

        % If last row is all off
        if all(board(5, :) == 0)
            fprintf('Solution Found! Press this pattern:\n');
            disp(press);
            return;
        end
    end

    disp('No solution found.');
end

function board = apply_press_matrix(board, press)
    % Apply all presses to the board
    for i = 1:5
        for j = 1:5
            if press(i, j)
                board = toggle(board, i, j);
            end
        end
    end
end

function board = toggle(board, x, y)
    % Toggle (x, y) and its 4 neighbors
    deltas = [0 0; 1 0; -1 0; 0 1; 0 -1];
    for k = 1:size(deltas, 1)
        nx = x + deltas(k, 1);
        ny = y + deltas(k, 2);
        if nx >= 1 && nx <= 5 && ny >= 1 && ny <= 5
            board(nx, ny) = mod(board(nx, ny) + 1, 2); % Flip 0 <-> 1
        end
    end
end