function [codebook] = LBG_algorithm(T, eps_split, eps_converge, bits, L)
    % Fast LBG algorithm 

    n = 1;                          
    K = 1;                          
    codebook = mean(T, 1);          
    goal_K = 2^(bits*L);                
    max_iter = 1000;                % Safety stop

    while true
        % --- Splitting step ---
        codebook = [codebook * (1 + eps_split); 
                    codebook * (1 - eps_split)];
        K = size(codebook, 1);

        % === Refinement for current K ===
        D_prev = inf;
        converged = false;

        while ~converged
            % --- Assignment step (vectorized) 
            D_all = pdist2(T, codebook, 'squaredeuclidean'); % (codebook and T now are matrixes, then do MSE) 
            [minDist, idx] = min(D_all, [], 2);               
            D = mean(minDist) / L;                           
 
            if abs(D_prev - D) / D < eps_converge
                converged = true;
            end
            D_prev = D;

            % --- Update step (vectorized centroid computation) 
            for i = 1:K
                members = (idx == i);
                if any(members)
                    codebook(i, :) = mean(T(members, :), 1);
                else
                    % Handle empty clusters: reassign from largest cluster
                    cluster_sizes = histcounts(idx, 1:K+1);
                    [~, maxIdx] = max(cluster_sizes);
                    members_max = find(idx == maxIdx);
                    randIdx = members_max(randi(length(members_max)));
                    codebook(i, :) = T(randIdx, :);
                end
            end

            % Safety stop
            n = n + 1;
            if n > max_iter
                warning('LBG did not converge');
                break;
            end
        end

        % Stop if desired codebook size reached
        if K >= goal_K
            break;
        end
    end
end