% climb profile: 0 -> 8000 m in 900 s then hold
t_end = 1200;
t_climb = 900;
t = (0:1:t_end)';                    % 1-second sample
alt = zeros(size(t));
alt(t<=t_climb) = (8000/t_climb) * t(t<=t_climb);
alt(t>t_climb) = 8000;

Altitude_ts = timeseries(alt, t);
assignin('base','Altitude_ts', Altitude_ts);
