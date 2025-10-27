% Sample data: Replace this with your n-by-2 objective data
% data = rand(100, 2);  % 100 random points for example

data1 = [0.116
0.122
0.123
0.125
0.141
0.124
0.145
0.129
0.145
0.136
0.146
0.138
0.145
0.138
0.146];

data2 = [229.8282
231.5549
229.0544
230.5661
232.5914
231.2841
231.7226
230.6889
230.7233
231.3736
230.1385
230.6164
229.9204
230.5649
230.0451];

data = [data1 data2];

labels = {
    'A1'; 'B1'; 'A2'; 'B2';
    'C1'; 'D1'; 'C2'; 'D2';
    'E1'; 'F1'; 'E2'; 'F2'; 'E3'; 'F3';
    'G3'
};

n = size(data, 1);
isPareto = true(n, 1);

% Find Pareto front manually (minimization)
for i = 1:n
    for j = 1:n
        if all(data(j,:) <= data(i,:)) && any(data(j,:) < data(i,:))
            isPareto(i) = false;
            break;
        end
    end
end

% Extract and sort Pareto points
paretoPoints = data(isPareto, :);
paretoLabels = labels(isPareto);
[~, sortIdx] = sort(paretoPoints(:,1));
paretoSorted = paretoPoints(sortIdx, :);
paretoSortedLabels = paretoLabels(sortIdx);

% Plot
figure;
scatter(data(:,1), data(:,2), 40, 'b', 'filled'); hold on;

% Add all labels
for i = 1:n
    text(data(i,1), data(i,2), labels{i}, ...
        'VerticalAlignment', 'bottom', ...
        'HorizontalAlignment', 'left', ...
        'FontSize', 12, 'Color', 'k');
end

% Highlight Pareto front
plot(paretoSorted(:,1), paretoSorted(:,2), 'r-', 'LineWidth', 2);
scatter(paretoSorted(:,1), paretoSorted(:,2), 60, 'r', 'filled');

xlabel('Bucket consumption');
ylabel('Sortie duration');
% title('Pareto Front with Custom Labels');
legend('All Points', 'Pareto Front', 'Location', 'best');
grid on;
