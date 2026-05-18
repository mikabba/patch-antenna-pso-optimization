function CstDefineMesh(mws)
    Mesh = invoke(mws,'Mesh');
    invoke(Mesh,'SetCreator','High Frequency');
    MeshSettings = invoke(mws,'MeshSettings');
    invoke(MeshSettings, 'SetMeshType','Hex');
    invoke(MeshSettings, 'Set','RatioLimitGeometry','5');
    

    % MeshSettings = invoke(mws,'MeshSettings');
    % invoke(MeshSettings, 'Set','RatioLimitGeometry','1');
end