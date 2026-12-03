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

%average/calculate mean for training subjects' tBodyAcc values by ctg
feature = M.("tBodyAcc-std()-X");
for i = 1:6
 categoryRows = strcmp(Activity,category(i));
 classMeans(i) = mean(feature(categoryRows), "omitnan");
end
disp("Categorical: " + strjoin(string(classMeans), ", "));

 actCat = categorical(Activity, category);
 boxchart(actCat, feature, 'MarkerSize', 0.7, 'JitterOutliers', 'on');
 ylim([-1.1 1.1]);
 title('Box Chart : tBodyAcc-stdX');
 xlabel('Activity');
 ylabel('tBodyAcc-std()-X');
