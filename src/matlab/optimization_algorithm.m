function [bestA, bestC,bestPosition,gbest_fitness_array,particles,bestFr] = optimization_algorithm()
    gbest_fitness_array = [];
    % PSO parameters
    numParticles = 50;
    numIterations = 100;
    w = 0.01; % inertia weight
    c1 = 2; % cognitive factor
    c2 = 1.8; % social factor

    % Define variable bounds
    lb1 = zeros(1, 32); % Lower bound for the first 32 variables
    ub1 = 4 * ones(1, 32); % Upper bound for the first 32 variables
    lb2 = zeros(1, 32); % Lower bound for the remaining 31 variables
    ub2 = 8 * ones(1, 32); % Upper bound for the remaining 31 variables

    lb = [lb1, lb2];
    ub = [ub1, ub2];

    % Initialize particles
    particles.position = rand(numParticles, numel(lb)) .* (ub - lb) + lb;
    particles.velocity = rand(numParticles, numel(lb)) .* (ub - lb) + lb;
    particles.bestPosition = particles.position;
    particles.bestValue = inf.*ones(numParticles, 1);
    [bestValue, index] = min(particles.bestValue);
    bestPosition = particles.bestPosition(index, :);
    for iteration = 1:numIterations
        
        % Update particle velocities and positions
        for i = 1:numParticles
            r1 = rand(size(lb));
            r2 = rand(size(lb));
            particles.velocity(i, :) = w * particles.velocity(i, :) + ...
                c1 * r1 .* (particles.bestPosition(i, :) - particles.position(i, :)) + ...
                c2 * r2 .* (bestPosition - particles.position(i, :));
                        % Update position
            particles.position(i, :) = particles.position(i, :) + particles.velocity(i, :);
            particles.position(i, :) = max(particles.position(i, :), lb);
            particles.position(i, :) = min(particles.position(i, :), ub);
        end
        
        for i = 1:numParticles
            
            vettore1 = particles.position(i,1:32);
            vettore2 = particles.position(i,33:end);

            A = zeros(4,8);
            for k = 1:32
                x = floor(vettore1(k))+1;
                y = floor(vettore2(k))+1;
                if(y > 8)
                    y = 8;
                end
                if x > 4
                    x = 4;
                end
                A(x,y) = 1;
            end
            [currentValue,fr] = objective_function(A);

            if currentValue < particles.bestValue(i)
                particles.bestValue(i) = currentValue;
                particles.bestPosition(i, :) = particles.position(i, :);
            end
            % Update global best
            if particles.bestValue(i) < bestValue
                bestFr = fr;
                bestValue = particles.bestValue(i);
                bestPosition = particles.bestPosition(i, :);
                bestA = A;
            end
           
            fprintf("Iterazione: %d\nParticella: %d\nBest value: %f\n\n",iteration,i,bestValue)
        end
        bestC = bestValue;
        gbest_fitness_array = [gbest_fitness_array;bestValue];
    end

end
