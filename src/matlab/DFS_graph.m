function isReachable = DFS_graph(x)
    
    A = incidenceMatrix(4,8);
    A_partial = A(logical(x), logical(x));
    
    
    isReachable = true;
    numNodes = numel(x);
    
    for i = 1:numNodes
        for j = 1:numNodes
            if x(i) && x(j)
                visited = false(1, numNodes);
                stack = j;
                
                while ~isempty(stack)
                    current = stack(end);
                    stack(end) = [];
                    
                    if ~visited(current)
                        visited(current) = true;
                        
                        
                        neighbors_full = find(A(current, :));
                        
                        neighbors = intersect(neighbors_full, find(x));
                        
                        stack = [stack, neighbors];
                    end
                end
                
                if ~visited(i)
                    isReachable = false;
                    break;
                end
            end
        end
    end                                     
end