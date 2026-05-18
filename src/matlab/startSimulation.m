function startSimulation(mws,SteadyStateLimit,exportpath)
    format = 'ri';
    CstDefineTimedomainSolver(mws,SteadyStateLimit);
    CstExportSparametersTXT(mws,exportpath);
    CstExportZMatrixTXT(mws,exportpath);
    CstExportYMatrixTXT(mws,exportpath);

end