function CstExportDiscretePortsTXT(mws, exportpath)

% Current
SelectTreeItem = invoke(mws,'SelectTreeItem','1D Results\Discrete Ports\Currents\Port 1 [1]');
ASCIIExport = invoke(mws,'ASCIIExport');
invoke(ASCIIExport,'Reset');
invoke(ASCIIExport,'SetVersion','2010');
invoke(ASCIIExport,'FileName',sprintf("%s_currents",exportpath));
invoke(ASCIIExport,'Execute');

% Impedences
SelectTreeItem = invoke(mws,'SelectTreeItem','1D Results\Discrete Ports\Impedences\Port 1 [1]');
ASCIIExport = invoke(mws,'ASCIIExport');
invoke(ASCIIExport,'Reset');
invoke(ASCIIExport,'SetVersion','2010');
invoke(ASCIIExport,'FileName',sprintf("%s_impedences",exportpath));
invoke(ASCIIExport,'Execute');

% % Voltages
SelectTreeItem = invoke(mws,'SelectTreeItem','1D Results\Discrete Ports\Voltages\Port 1 [1]');
ASCIIExport = invoke(mws,'ASCIIExport');
invoke(ASCIIExport,'Reset');
invoke(ASCIIExport,'SetVersion','2010');
invoke(ASCIIExport,'FileName',sprintf("%s_voltages",exportpath));
invoke(ASCIIExport,'Execute');
end
