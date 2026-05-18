function CstExportYMatrixTXT(mws, exportpath)

% Current
SelectTreeItem = invoke(mws,'SelectTreeItem','1D Results\Y Matrix\Y1,1');
ASCIIExport = invoke(mws,'ASCIIExport');
invoke(ASCIIExport,'Reset');
invoke(ASCIIExport,'SetVersion','2010');
invoke(ASCIIExport,'FileName',sprintf("%s_Ymatrix",exportpath));
invoke(ASCIIExport,'Execute');


end
