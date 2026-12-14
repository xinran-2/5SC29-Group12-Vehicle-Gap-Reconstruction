function cfg = default_config()
%DEFAULT_CONFIG Proposed settings; confirm with the team before benchmarking.
cfg.seed = 12;
cfg.nominal_dt_s = 0.1; % Verify against actual timestamps.
cfg.units = 'SI';
cfg.observation_policy = 'complete_dropout';
cfg.information_set = 'past_only';
cfg.gap_lengths_samples = []; % Fill after checking eligible continuous data.
cfg.error_tolerance_m = []; % Justify before inspecting final test rankings.
cfg.data_version = ''; % Set when Task 1 publishes a clean data version.
end
