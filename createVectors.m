function T = createVectors(audio, L)
    % Costruisce insiemi di vettori L-dimensionali dal segnale audio.


    [numSamples, numChannels] = size(audio);
    
    if numChannels == 1

        if L > numSamples
            error('L is larger than the number of samples in the audio.');
        end

        % # vectors
        N = floor(numSamples / L);
        
        
        % Costruzione della matrice di vettori L-dimensionali contenente i
        % samples di dimensione L ai quali si vorrà poi associare
        % iterativamente il più vicino y
        T = reshape(audio(1:N*L), L, N)';
        fprintf('created %d vectors of %d\n dimension', N, L);
        
    else
        error('The signal is not mono');
    end
end