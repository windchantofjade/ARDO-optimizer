function plot_2d_convergence(algorithmsData)
    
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
    
    numAlgorithms = length(algorithmsData);
    numIterations = size(algorithmsData{1}, 2);  
   
    meanData = cell(numAlgorithms, 1);
    for i = 1:numAlgorithms
        meanData{i} = mean(algorithmsData{i}, 1); 
    end

    figure('Position', [100 100 1000 600]);
    
    colors = lines(numAlgorithms); 
    markers = {'o', 's', '^', 'd', 'v', '<', '>', 'p', '*', 'h', 'x'};
    lineStyles = {'-', '--', '-.', ':', '-', '--', '-.', ':', '-', '--', '-.'};

    hold on; 
    for i = 1:numAlgorithms

        markerIndices = 1:50:numIterations;
        
        plot(1:numIterations, meanData{i}, ...
            'Color', colors(i,:), ...          
            'LineStyle', lineStyles(i), ...   
            'LineWidth', 1.5, ...              
            'Marker', markers(i), ...          
            'MarkerIndices', markerIndices, ...
            'MarkerSize', 6, ...               
            'DisplayName', algorithmNames{i}); 
    end
    
    set(gca, 'YScale', 'log'); 
    
    xlabel('Iteration', 'FontSize', 12);
    ylabel('Average best fitness', 'FontSize', 12);
    
    grid on;                 
    grid minor;              
    legend(...
    'Location', 'northeast', ...
    'FontSize', 10, ...
    'NumColumns', 3, ...
    'Box', 'on', ...   
    'Orientation', 'vertical'); 
    box on;                  
    set(gca, 'FontSize', 11);
    xlim([1 numIterations]);  
    set(gcf, 'Color', 'w');  
    set(gca, 'GridLineStyle', ':');     
    set(gca, 'MinorGridLineStyle', ':');

    % print('11alg_convergence_curves', '-dpng', '-r300');  % 300dpi PNG
end