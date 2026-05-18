function createPatch2(mws,A,W,L,Ht,Hs,Fi)
    first = 1;
    % lato_quadrato = sqrt(((L-Fi)*W/32));
    [nRow,nCol] = size(A);
    lato_quadratox = W/nCol;
    lato_quadratoy = (L-Fi)/nRow;
    for i = 1:nRow
        for j = 1:nCol
            Name = sprintf('Patch%d%d',i,j);
            component = 'component1';
            x = (j - 1) * lato_quadratox -W/2;
            y = (i - 1) * lato_quadratoy -L/2+Fi;
            Xrange = [x x+lato_quadratox];
            Yrange = [y y+lato_quadratoy];
            Zrange = [Ht+Hs Ht+Hs+Ht];
    
            if A(i, j) == 1
                material = 'Copper (annealed)';
                Cstbrick(mws, Name, component, material, Xrange, Yrange, Zrange)
                if first
                    component1 = sprintf("component1:Patch%d%d",i,j);
                    first = 0;
                else
                    component2 = sprintf("component1:Patch%d%d",i,j);
                    CstAdd(mws,component1,component2)
                end
            else
                % material = 'Air';
            end
    
    
    
        end
    end
    CstRename(mws,component1,"Patch2");
end