function T = createVectors(audio, L)
    % Construct L-dimensional vectors from an audio signal.
    %
    % INPUT:
    %   audio - Audio signal (mono or stereo)
    %   L     - Vector dimension (number of samples per vector)
    %
    % OUTPUT:
    %   T     - Matrix of L-dimensional vectors 

    [numSamples, numChannels] = size(audio);

    if numChannels == 1  

        if L > numSamples
            error('L is larger than the number of samples in the audio.');
        end

        % Number of complete vectors possible
        N = floor(numSamples / L);

        % Reshape first N*L samples into N rows, each with L samples
        % reshape(...) returns an LxN matrix, so transpose to NxL
        T = reshape(audio(1:N*L), L, N)';

        fprintf('Created %d vectors of %d dimensions\n', N, L);

    else
        error('The signal is not mono');
    end
end