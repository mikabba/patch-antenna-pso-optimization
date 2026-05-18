function createPatch(mws,min_f,max_f,A)

W = 16.88e3;
L = 13.77e3;
Fi = 5.26e3;
% Wf = 3.19e3;
Wf = 6.845e3;
Wg = 32e3;
Lg = 32e3;
Ht = 0.035e3;
Hs = 0.125e3;
Gpf = 0.4e3;
Name = 'Ground';
component = 'component1';
material = 'Copper (annealed)';
Xrange = [-0.5*Wg 0.5*Wg];
Yrange = [-0.5*Lg 0.5*Lg];
Zrange = [0 Ht];
Cstbrick(mws, Name, component, material, Xrange, Yrange, Zrange)

Name = 'PEN_Substrate';
component = 'component1';
material = 'PEN';
Xrange = [-0.5*Wg 0.5*Wg];
Yrange = [-0.5*Lg 0.5*Lg];
Zrange = [Ht Ht+Hs];
Cstbrick(mws, Name, component, material, Xrange, Yrange, Zrange)


Name = 'Patch';
component = 'component1';
material = 'Copper (annealed)';
Xrange = [-W/2 W/2];

Yrange = [-L/2 -L/2+Fi];
Zrange = [Ht+Hs Ht+Hs+Ht];
Cstbrick(mws, Name, component, material, Xrange, Yrange, Zrange)

%% Patch2
createPatch2(mws,A,W,L,Ht,Hs,Fi)
component1 = 'component1:Patch';
component2 = 'component1:Patch2';
CstAdd(mws,component1,component2)
%%

Name = 'Empty space';
component = 'component1';
material = 'Copper (annealed)';
Xrange = [-((Wf/2)+Gpf)  ((Wf/2)+Gpf)];
Yrange = [-L/2+Fi -L/2];
Zrange = [Ht+Hs Ht+Hs+Ht];
Cstbrick(mws, Name, component, material, Xrange, Yrange, Zrange)

component1 = 'component1:Patch';
component2 = 'component1:Empty space';
CstSubtract(mws,component1,component2)

Name = 'FeedLine';
component = 'component1';
material = 'Copper (annealed)';
Xrange = [-Wf/2 Wf/2];
Yrange = [-L/2+Fi -Lg/2];
Zrange = [Ht+Hs Ht+Hs+Ht];
Cstbrick(mws, Name, component, material, Xrange, Yrange, Zrange)


component1 = 'component1:Patch';
component2 = 'component1:FeedLine';
CstAdd(mws,component1,component2)

PortNumber = 1;
CstPickMidPoint(mws,"Patch",4)
CstPickMidPoint(mws,"Ground",6)
CstDiscretePort(mws,PortNumber,[0 -1.6e4 195],[0 -1.6e4 0])
for monitorindex = min_f:0.05:max_f
    CstDefineEfieldMonitor(mws,strcat('e-field', num2str(monitorindex)), monitorindex)
    CstDefineHfieldMonitor(mws,strcat('h-field', num2str(monitorindex)), monitorindex)
    CstDefineFarfieldMonitor(mws,strcat('Farfield',num2str(monitorindex)), monitorindex)
end
end