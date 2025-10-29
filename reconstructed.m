function [T_reconstructed, indices] = reconstructed(T, codebook)

    N = size(T,1);
    T_reconstructed = zeros(size(T));
    indices = zeros(N, 1);

    for s = 1:N
        x = T(s,:);
        distances = vecnorm(codebook - x, 2, 2).^2;
        [~, idx] = min(distances);      
        T_reconstructed(s,:) = codebook(idx, :);
        indices(s) = idx;
    end
end