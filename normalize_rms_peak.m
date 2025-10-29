function x_out = normalize_rms_peak(x_in, target_rms, peak_ceiling)
% x_in: mono signal in [-1,1]
% target_rms: e.g., 0.05  (~ -26 dBFS)  -> 10^(-26/20) ≈ 0.0501
% peak_ceiling: e.g., 0.999 to avoid clipping

x = x_in(:);
x = x - mean(x);                     % remove DC
r = rms(x) + eps;
s_rms = target_rms / r;

% ensure we don't clip when scaling
m = max(abs(x));
s_peak = peak_ceiling / max(m, eps);

s = min(s_rms, s_peak);
x_out = s * x;
end