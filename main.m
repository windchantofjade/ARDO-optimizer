% main
clear
clc

% MATLAB’s built-in parallel computing tools are supported.

if isempty(gcp('nocreate'))
    NumWorkers = 3; 
    parpool("local", NumWorkers);
end


agent_nums = 50;
dim = 20;
lb = -100.*ones(1, dim);
ub = 100.*ones(1, dim);
Max_iter = 1000;
runs = 51;
Fun_name = 'F12';
[~,~,~,fobj] = CEC2022(Fun_name);

HHO_best_scores = zeros(runs, Max_iter);
ALA_best_scores = zeros(runs, Max_iter);
WO_best_scores = zeros(runs, Max_iter);
AEFA_best_scores = zeros(runs, Max_iter);
TOC_best_scores = zeros(runs, Max_iter);
RIME_best_scores = zeros(runs, Max_iter);
AROA_best_scores = zeros(runs, Max_iter);
DOA_best_scores = zeros(runs, Max_iter);
GWCA_best_scores = zeros(runs, Max_iter);
PO_best_scores = zeros(runs, Max_iter);
ARDO_best_scores = zeros(runs, Max_iter);

% parfor for parallel
parfor i=1:runs
% for i=1:runs
    tic;
    %swarm based
    [HHO_best_score,HHO_best_pos,HHO_cr_curve]=HHO(agent_nums,Max_iter,lb,ub,dim,fobj);
    [ALA_best_score,ALA_best_pos,ALA_cr_curve]=ALA(agent_nums,Max_iter*agent_nums,lb,ub,dim,fobj);
    [WO_best_score,WO_best_pos,WO_cr_curve]=WO(agent_nums,Max_iter,lb,ub,dim,fobj);
    %physics based
    [AEFA_best_score,AEFA_best_pos,AEFA_cr_curve]=AEFA(agent_nums,Max_iter,lb,ub,dim,fobj);
    [TOC_best_score,TOC_best_pos,TOC_cr_curve]=TOC(agent_nums,Max_iter,lb,ub,dim,fobj);
    [RIME_best_score,RIME_best_pos,RIME_cr_curve]=RIME(agent_nums,Max_iter,lb,ub,dim,fobj);
    [AROA_best_score, AROA_best_pos, AROA_cr_curve] = AROA(agent_nums, dim, lb, ub, fobj, Max_iter*agent_nums);
    %human based
    [DOA_best_score,DOA_best_pos,DOA_cr_curve]=DOA(agent_nums,Max_iter,lb,ub,dim,fobj);
    [GWCA_best_score,GWCA_best_pos,GWCA_cr_curve]=GWCA(agent_nums,Max_iter,lb,ub,dim,fobj);
    [PO_best_score,PO_best_pos,PO_cr_curve]=PO(agent_nums,Max_iter,lb,ub,dim,fobj);
    [ARDO_best_score,ARDO_best_pos,ARDO_cr_curve,ARDO_cncc_history]=ARDO(agent_nums,Max_iter,lb,ub,dim,fobj);
    %fprintf("Fun no. %ld, run no. %ld, best score: %ld\n",i,j,best_score);
    fprintf("run no. %ld\n",i);
    ARDO_best_scores(i,:) = ARDO_cr_curve';
    HHO_best_scores(i,:) = HHO_cr_curve';
    ALA_best_scores(i,:) = ALA_cr_curve';
    WO_best_scores(i,:) = WO_cr_curve';
    AEFA_best_scores(i,:) = AEFA_cr_curve';
    TOC_best_scores(i,:) = TOC_cr_curve';
    RIME_best_scores(i,:) = RIME_cr_curve';
    AROA_best_scores(i,:) = AROA_cr_curve';
    DOA_best_scores(i,:) = DOA_cr_curve';
    GWCA_best_scores(i,:) = GWCA_cr_curve';
    PO_best_scores(i,:) = PO_cr_curve';
    toc;
end

save("for_figs/"+Fun_name+"D"+string(dim)+"_"+"R51I1000_"+string(datestr(now,'yyyy-mm-dd_HH_MM_SS'))+'.mat', ...
    "HHO_best_scores","ALA_best_scores","WO_best_scores", ...
    "AEFA_best_scores","TOC_best_scores","RIME_best_scores","AROA_best_scores", ...
    "DOA_best_scores","GWCA_best_scores","PO_best_scores","ARDO_best_scores");

algorithmsData = cell(11, 1);
algorithmsData{1} = ARDO_best_scores;
algorithmsData{2} = HHO_best_scores;
algorithmsData{3} = ALA_best_scores;
algorithmsData{4} = WO_best_scores;
algorithmsData{5} = AEFA_best_scores;
algorithmsData{6} = TOC_best_scores;
algorithmsData{7} = RIME_best_scores;
algorithmsData{8} = AROA_best_scores;
algorithmsData{9} = DOA_best_scores;
algorithmsData{10} = GWCA_best_scores;
algorithmsData{11} = PO_best_scores;
plot_2d_convergence(algorithmsData);
plot_boxplot(algorithmsData);