function [codebook] = LBG_algorithm(T, epsilon, bits, L)

    n = 1;
    D_prev = inf;
    K = 1;
    codebook = mean(T, 1);
    goal_K = 2^(bits * L);

    while true

        codebook = [codebook + epsilon; codebook - epsilon]; 
        K = size(codebook, 1);

        D_prev = inf;
        
        converged = false;
    
        while ~converged
    
            regions = cell(1, K);
            D = 0;
    
            for s = 1:size(T,1)
    
                x = T(s, :);
                distances = vecnorm(codebook - x, 2, 2).^2; 
                [minDist, idx] = min(distances);
                regions{idx} = [regions{idx}; x];
                D = D + minDist;
               
            end
    
            D = D / (L * size(T,1)); 
    
            Distortion = abs(D_prev - D)/D;
        
            if Distortion < epsilon
                converged = true;
            end
        
            D_prev = D;
        
            for i = 1:K
                if ~isempty(regions{i})
                    codebook(i,:) = mean(regions{i}, 1);
                else %per evitare che un codevector rimanga orfano si prende l'idx della regione con più vettori e si prende a caso un vettore e quello diventa il nuovo centroide
                    [~, maxIdx] = max(cellfun(@(x) size(x, 1), regions)); %cellfun restituisce un vettore con un numero di vettori in ogni regione
                    randIdx = randi(size(regions{maxIdx}, 1));
                    codebook(i, :) = regions{maxIdx}(randIdx, :);  
                end
            end
    
            n = n + 1;
    
            if n > 1000
                warning("LBG didn't converge");
                break;
            end
        end
        
        if K >= goal_K
            break;
        end
    end
end
    
    
