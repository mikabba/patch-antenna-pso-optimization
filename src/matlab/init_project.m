function [mws,cst,exportpath] = init_project(min_f,max_f)
    cst = actxserver('CSTStudio.application');
    mws = cst.invoke('NewMWS');
    
    Geometry = "um";
    Frequency = 'GHz';
    Time = 'ns';
    TemperatureUnit = 'Kelvin';
    Voltage = 'V';
    Current = 'A';
    Resistance = 'Ohm';
    Conductance  = 'S';
    Capacitance = 'PikoF';
    Inductance = 'NanoH';
    CstDefineUnits(mws,Geometry, Frequency, Time, TemperatureUnit, Voltage, Current, Resistance, Conductance, Capacitance, Inductance);
    ComponentList = 'component1';

    CstDefineFrequencyRange(mws,min_f,max_f)
    CstMeshInitiator(mws)
    
    minfrequency = 1.5;
    x='expanded open';
    CstDefineOpenBoundary(mws,minfrequency,x,x,x,x,x,x)
    XminSpace = 0;
    XmaxSpace = 0;
    YminSpace = 0;
    YmaxSpace = 0;
    ZminSpace = 0;
    ZmaxSpace = 0;
    CstDefineBackroundMaterial(mws,XminSpace,XmaxSpace, YminSpace, YmaxSpace, ZminSpace, ZmaxSpace)
    
    CstCopperAnnealedLossy(mws)
    CstFR4lossy(mws)
    CstPEN(mws)
    CstAir(mws)
    exportpath = sprintf("%s\\cst api\\Export_file2",pwd);%NameofyourFile should be the same with the name of the file of line 133 bellow
end