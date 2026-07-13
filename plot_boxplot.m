function plot_boxplot(algorithmsData)

    algorithmNames = {
        'ARDO'
        'HHO'
        'ALA'
        'WO'
        'AEFA'
        'TOC'
        'RIME'
        'AROA'
        'DOA'
        'GWCA'
        'PO'
    };
    
    lastIter = cell(11,1);  
    for i=1:11
        lastIter{i} = algorithmsData{i}(:,end);  
    end
    
    boxMat = [];
    for i=1:11
        boxMat = [boxMat, lastIter{i}];  
    end
    
    figure('Position',[200,200,1000,600]); 
    h = boxplot(boxMat, 'Labels', algorithmNames, 'Whisker',1.5);
    
    set(gca, 'YScale', 'log');
    
    set(findobj(h,'Type','line'), 'LineWidth',1.2, 'Color',[0.3,0.5,0.7]);
    set(findobj(h,'Marker','+'), 'MarkerSize',6, 'Color','r');
    
    xlabel('Algorithm', 'FontSize',12);
    ylabel('Fitness Value', 'FontSize',12);
    
    set(gca, 'XTickLabelRotation',45, 'FontSize',10);
    grid on;  set(gca, 'GridLineStyle',':');  
    set(gcf, 'Color','w');  
    box on;  
    
    xlim([0.5 11.5]);
end