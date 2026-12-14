function projectRoot = setup_project()
%SETUP_PROJECT Add project paths; do not download data or run analysis.
projectRoot = fileparts(mfilename('fullpath'));
addpath(fullfile(projectRoot, 'config'));
addpath(genpath(fullfile(projectRoot, 'src')));
fprintf('Project paths added: %s\n', projectRoot);
fprintf('Read docs/INTERFACES.md and docs/EVALUATION.md before analysis.\n');
end
