% Define o número de amostras
N = 128;

% Cria o vetor de índices
n = 0:N-1;

% Gera a frequência principal
x1 = sin(2*pi*0.1*n);

% Gera a componente harmônica
x2 = 0.5*sin(2*pi*0.2*n);

% Soma os sinais
x = x1 + x2;

% Calcula a FFT do sinal composto
X = fft(x);

% Plota o espectro do sinal
plot(abs(X))

% O espectro apresenta a frequência principal e sua componente harmônica. Esse tipo de análise é muito utilizado no diagnóstico de vibrações e falhas mecânicas.
