function sample = sampleEllipsoid(invK)
    % Calculate the dimension of the ellipsoid
    n = size(invK, 1);

    % Calculate the Cholesky decomposition of invK
    L = chol(invK, 'lower');

    while true
        % Generate n independent random samples from a standard normal distribution
        z = rand(n, 1);
        %z = sample_unifromDist(K_sqrt);

        % Create a vector x by multiplying z with the Cholesky matrix L
        x = L * z;

        % Normalize x by dividing each element by its Euclidean norm
        p = x / norm(x);

        % Check if p lies within the ellipsoid
        if p' * invK * p <= 1
            % If it does, return the sample
            sample = p;
            return;
        end
    end
end
