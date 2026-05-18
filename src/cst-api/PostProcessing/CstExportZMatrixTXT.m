function CstExportZMatrixTXT(mws, exportpath)

% Current
SelectTreeItem = invoke(mws,'SelectTreeItem','1D Results\Z Matrix\Z1,1');
plot1d = invoke(mws,"Plot1D");
invoke(plot1d,"PlotView","real");
ASCIIExport = invoke(mws,'ASCIIExport');
invoke(ASCIIExport,'Reset');
invoke(ASCIIExport,'SetVersion','2010');
invoke(ASCIIExport,'FileName',sprintf("%s_Zmatrix",exportpath));
invoke(ASCIIExport,'Execute');


end
