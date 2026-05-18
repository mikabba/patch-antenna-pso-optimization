clc
clear
close all
addpath('Home');
addpath('Materials');
addpath('Modeling');
addpath('PostProcessing');
addpath('Simulation');
addpath('cst api');
addpath('cstapitest');

[bestA, bestC,bestPosition,gbest_fitness_array,particles,bestFr] = optimization_algorithm()
figure,plot(gbest_fitness_array)
