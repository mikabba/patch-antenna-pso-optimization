function [freq,Smatrix,Ymatrix,Zmatrix] = model_cst(A)
SteadyStateLimit = -5.8;
min_f = 1;
max_f = 6.05;
[mws,cst,exportpath] = init_project(min_f,max_f);
createPatch(mws,min_f,max_f,A);

startSimulation(mws,SteadyStateLimit,exportpath);
% 
[freq,Smatrix,Ymatrix,Zmatrix] = get_result(exportpath);

CstSaveProject(mws,"prova");
invoke(mws,"Quit");
end
