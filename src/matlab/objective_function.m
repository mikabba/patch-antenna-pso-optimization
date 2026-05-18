function [C,fr,Z,S] = objective_function(y)
    x = reshape(y.', 1, []);
    
    constraints = [];
    constraints = [constraints;x(1)+x(2)+x(3)>=1];
    constraints = [constraints;x(6)+x(7)+x(8)>=1];
    constraints = [constraints;x(3)+x(4)+x(5)+x(6)>=1];
    constraints = [constraints;DFS_graph(x)];
    
    constraints = [constraints;sum(x)/32 >= 0.6];
    fr = [];


    if all(constraints)
        A = reshape(x,[8,4])';
        [freq, Smatrix, Ymatrix, Zmatrix] = model_cst(A);
        [value, index] = min(Smatrix);
        fc = 4;
        fr = freq(index);
        Z = Zmatrix(index);
        S = Smatrix(index);
        delta = 0.6;
    
        if (fr > fc - delta && fr < fc + delta)
            C = abs(50 - Zmatrix(index)) * exp(-1 + fr / fc);
            
        else
            C = 1000;
        end
    else
        C = 1000;
    end
end
