% Параметры фильтра верхних частот
Fp = 3e3;   % Частота полосы пропускания, Гц
Ap = 0.5;   % Пульсации в полосе пропускания, дБ
Fs = 1e3;   % Частота полосы заграждения, Гц
As = 40;    % Ослабление в полосе заграждения, дБ

% Создание объекта фильтра
r = rffilter("FilterType", "Chebyshev", ...
             "ResponseType", "Highpass", ...
             "Implementation", "Transfer function", ...
             "PassbandFrequency", Fp, ...
             "PassbandAttenuation", Ap, ...
             "StopbandFrequency", Fs, ...
             "StopbandAttenuation", As);

% Визуализация АЧХ
frequencies = linspace(0, 10e3, 1001);
rfplot(r, frequencies);
grid on;
title('АЧХ фильтра Чебышева (верхних частот)');