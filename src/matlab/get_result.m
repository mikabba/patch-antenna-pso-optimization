function [freq,Smatrix,Ymatrix,Zmatrix] = get_result(exportpath)
% CstExportTouchstone(mws,"Result/",'ri');
[freq,Smatrix] = readFromTxtFile(exportpath,"_Smatrix");
[freq,Ymatrix] = readFromTxtFile(exportpath,"_Ymatrix");
[freq,Zmatrix] = readFromTxtFile(exportpath,"_Zmatrix");


end