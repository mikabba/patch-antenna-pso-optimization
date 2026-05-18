function [freq,matrix] = readFromTxtFile(exportparth,nome_file)

    % Apre il file in lettura
    nome_file = sprintf("%s%s",exportparth,nome_file);
    fileID = fopen(nome_file, 'r');
    
    % % Ignora le prime 2 righe di intestazione
    for i = 1:2
        fgetl(fileID);
    end
    
    % Legge i dati dal file e li memorizza in un array
    data = fscanf(fileID, '%f %f', [2, inf]);
    data = data';
    
    % Chiude il file
    fclose(fileID);
    
    % Estrai le colonne desiderate
    freq = data(:,1);
    matrix = data(:,2);

    
end