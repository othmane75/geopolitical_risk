%Create the fuzzy interference
fis = mamfis('Name', 'GeopoliticalRisk');

%Input Variables
fis = addInput(fis, [0,10], 'Name', 'PoliticalStability');
fis = addInput(fis, [0,10], 'Name', 'MilitaryTension');
fis = addInput(fis, [0,10], 'Name', 'EconomicFragility');
fis = addInput(fis, [0,10], 'Name', 'ExternalDependency');

%Output Variable
fis = addOutput(fis, [0,100], 'Name', 'GeopoliticalRisk');

%Membership Functions

% Input 1: Political Stability
fis = addMF(fis, 'PoliticalStability', 'trapmf', [0 0 3 6], 'Name', 'Low');
fis = addMF(fis, 'PoliticalStability', 'trimf',  [2 5 8],   'Name', 'Medium');
fis = addMF(fis, 'PoliticalStability', 'trapmf', [4 7 10 10], 'Name', 'High');

% Input 2: Military Tension
fis = addMF(fis, 'MilitaryTension', 'trapmf', [0 0 3 6],   'Name', 'Low');
fis = addMF(fis, 'MilitaryTension', 'trimf',  [2 5 8],     'Name', 'Medium');
fis = addMF(fis, 'MilitaryTension', 'trapmf', [4 7 10 10], 'Name', 'High');

% Input 3: Economic Fragility
fis = addMF(fis, 'EconomicFragility', 'trapmf', [0 0 3 6],   'Name', 'Low');
fis = addMF(fis, 'EconomicFragility', 'trimf',  [2 5 8],     'Name', 'Medium');
fis = addMF(fis, 'EconomicFragility', 'trapmf', [4 7 10 10], 'Name', 'High');

% Input 4: External Dependency
fis = addMF(fis, 'ExternalDependency', 'trapmf', [0 0 3 6],   'Name', 'Low');
fis = addMF(fis, 'ExternalDependency', 'trimf',  [2 5 8],     'Name', 'Medium');
fis = addMF(fis, 'ExternalDependency', 'trapmf', [4 7 10 10], 'Name', 'High');

%Output: Geopolitical Risk
fis = addMF(fis, 'GeopoliticalRisk', 'trapmf', [0 0 10 25], 'Name', 'VeryLow');
fis = addMF(fis, 'GeopoliticalRisk', 'trimf', [15 30 45], 'Name', 'Low');
fis = addMF(fis, 'GeopoliticalRisk', 'trimf', [35 50 65], 'Name', 'Medium');
fis = addMF(fis, 'GeopoliticalRisk', 'trimf', [55 70 85], 'Name', 'High');
fis = addMF(fis, 'GeopoliticalRisk', 'trapmf', [75 90 100 100], 'Name', 'VeryHigh');

%Rule Base

fis = addRule(fis, [1 3 3 3 5 1 1]);
fis = addRule(fis, [1 3 3 2 5 1 1]);
fis = addRule(fis, [1 3 2 3 5 1 1]);
fis = addRule(fis, [1 2 3 3 5 1 1]);
fis = addRule(fis, [2 2 3 3 4 1 1]);
fis = addRule(fis, [2 3 2 2 4 1 1]);
fis = addRule(fis, [2 3 1 3 4 1 1]);
fis = addRule(fis, [1 2 2 2 4 1 1]);
fis = addRule(fis, [1 1 3 3 4 1 1]);
fis = addRule(fis, [1 2 3 1 4 1 1]);
fis = addRule(fis, [2 2 2 2 3 1 1]);
fis = addRule(fis, [2 1 3 2 3 1 1]);
fis = addRule(fis, [3 3 2 2 3 1 1]);
fis = addRule(fis, [1 1 2 1 3 1 1]);
fis = addRule(fis, [2 2 1 3 3 1 1]);
fis = addRule(fis, [3 2 3 1 3 1 1]);
fis = addRule(fis, [3 1 2 1 2 1 1]);
fis = addRule(fis, [3 2 1 2 2 1 1]);
fis = addRule(fis, [3 1 1 2 2 1 1]);
fis = addRule(fis, [2 1 1 1 2 1 1]);
fis = addRule(fis, [3 1 1 1 1 1 1]);
fis = addRule(fis, [3 1 1 2 1 1 1]);

% Gap filling rules
fis = addRule(fis, [3 3 1 1 3 1 1]);  
fis = addRule(fis, [3 1 3 1 3 1 1]);  
fis = addRule(fis, [1 3 1 3 3 1 1]);  
fis = addRule(fis, [2 3 3 1 4 1 1]);  
fis = addRule(fis, [3 2 2 2 2 1 1]);  
fis = addRule(fis, [1 1 1 1 2 1 1]);  



% Test the four countries

% [PoliticalStability, MilitaryTension, EconomicFragility, ExternalDependency]

Morocco = evalfis(fis, [6.0, 4.0, 6.0, 5.5]);
Libya   = evalfis(fis, [1.5, 8.5, 7.5, 6.5]);
Egypt   = evalfis(fis, [4.5, 5.0, 7.0, 6.5]);
Norway  = evalfis(fis, [9.5, 1.0, 1.5, 2.0]);

fprintf('Morocco Risk Score : %.1f / 100\n', Morocco);
fprintf('Libya Risk Score   : %.1f / 100\n', Libya);
fprintf('Egypt Risk Score   : %.1f / 100\n', Egypt);
fprintf('Norway Risk Score  : %.1f / 100\n', Norway);


%Synthetic Test Data

testData = [
% Stab  Tens  Frag  Dep   ExpectedRisk

% Obvious Very High Risk
  1.0   9.0   9.0   8.0;
  1.5   8.0   8.5   7.0;
  2.0   8.5   7.5   8.5;

% Obvious High Risk
  3.0   7.0   7.5   6.5;
  2.5   6.5   8.0   5.0;
  3.5   7.5   6.0   7.0;

% Obvious Medium Risk
  5.0   5.0   5.0   5.0;
  4.5   4.5   6.0   5.5;
  6.0   5.5   5.5   4.5;

% Obvious Low Risk
  7.5   2.5   3.0   3.5;
  8.0   2.0   2.5   4.0;
  7.0   3.0   2.0   3.0;

% Obvious Very Low Risk
  9.0   1.0   1.5   1.5;
  9.5   1.5   1.0   2.0;
  8.5   1.0   2.0   1.0;

% Boundary Cases
  5.0   5.0   2.0   8.0;
  2.0   5.0   5.0   5.0;
  8.0   5.0   5.0   5.0;
  5.0   2.0   8.0   5.0;
  5.0   8.0   2.0   5.0;

% Mixed Cases
  8.0   8.0   2.0   2.0;
  2.0   2.0   8.0   8.0;
  8.0   2.0   8.0   2.0;
  2.0   8.0   2.0   8.0;
  5.0   8.0   8.0   2.0;

% Real Country Profiles
  6.0   4.0   6.0   5.5;  % Morocco
  1.5   8.5   7.5   6.5;  % Libya
  4.5   5.0   7.0   6.5;  % Egypt
  9.5   1.0   1.5   2.0;  % Norway
  3.0   6.0   7.0   6.0;  % Algeria (estimated)
];

% Run all test cases through the system
results = zeros(size(testData, 1), 1);
for i = 1:size(testData, 1)
    results(i) = evalfis(fis, testData(i,:));
end

% Display results
fprintf('\n--- Synthetic Test Results ---\n');
for i = 1:size(testData, 1)
    fprintf('Test %2d | Stab:%.1f Tens:%.1f Frag:%.1f Dep:%.1f | Risk: %.1f\n', ...
        i, testData(i,1), testData(i,2), testData(i,3), testData(i,4), results(i));
end

% Visualization
figure;
plotmf(fis, 'input', 1);
title('Political Stability Membership Functions');

figure;
plotmf(fis, 'input', 2);
title('Military Tension Membership Functions');

figure;
plotmf(fis, 'input', 3);
title('Economic Fragility Membership Functions');

figure;
plotmf(fis, 'input', 4);
title('External Dependency Membership Functions');

figure;
plotmf(fis, 'output', 1);
title('Geopolitical Risk Output Membership Functions');

% Surface Plots
figure;
gensurf(fis, [1 2]);
title('Risk Surface: Political Stability vs Military Tension');

figure;
gensurf(fis, [3 4]);
title('Risk Surface: Economic Fragility vs External Dependency');


% Final Summary
fprintf('\n========================================\n');
fprintf('   GEOPOLITICAL RISK ASSESSMENT SYSTEM\n');
fprintf('========================================\n');
fprintf('Country        Risk Score   Risk Level\n');
fprintf('----------------------------------------\n'); 
countries = {'Morocco', 'Libya', 'Egypt', 'Norway'};
scores = [Morocco, Libya, Egypt, Norway];
for i = 1:4
    if scores(i) < 20
        level = 'Very Low';
    elseif scores(i) < 40
        level = 'Low';
    elseif scores(i) < 60
        level = 'Medium';
    elseif scores(i) < 80
        level = 'High';
    else
        level = 'Very High';
    end
    fprintf('%-15s %-12.1f %s\n', countries{i}, scores(i), level);
end

