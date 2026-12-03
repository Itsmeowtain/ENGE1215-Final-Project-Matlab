clc;

M = readtable('train.csv', "VariableNamingRule","preserve");
height(M);
%Find and filter any missing readings
M = rmmissing(M);
height(M);
Activity = M.Activity;

disp(size(Activity)); %Debug , array size 7352

classMeans = nan(6,1);
category = ["STANDING", "SITTING", "LAYING","WALKING", "WALKING_DOWNSTAIRS","WALKING_UPSTAIRS"];

%average/calculate mean for all test subjects' tBodyAcc values by ctg
%create a boxplot for all 6 categories
feature = M.("tBodyAcc-std()-X");
figure; hold on;
for i = 1:6
 categoryRows = strcmp(Activity,category(i));
 classMeans(i) = mean(feature(categoryRows), "omitnan");
 temp = categorical(Activity, category);
 boxchart(temp, feature, 'GroupByColor', temp, 'BoxWidth', 1.5, 'MarkerSize', 0.7, 'JitterOutliers', 'on');
 ylim([-1.1 1.1]);
 title('Box Chart : tBodyAcc-stdX');
end
disp(classMeans);

