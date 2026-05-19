% Define a primeira taxa de amostragem
fs1 = 1000;

% Define a segunda taxa de amostragem (menor)
fs2 = 100;

% Cria o vetor de tempo para fs1
t1 = 0:1/fs1:1;

% Cria o vetor de tempo para fs2
t2 = 0:1/fs2:1;

% Define a frequência do sinal
f0 = 300;

% Gera o sinal senoidal com alta taxa de amostragem
x1 = sin(2*pi*f0*t1);

% Gera o sinal senoidal com baixa taxa de amostragem
x2 = sin(2*pi*f0*t2);

% Calcula a FFT do primeiro sinal
X1 = fft(x1);

% Calcula a FFT do segundo sinal
X2 = fft(x2);

% Divide a janela gráfica em 2 gráficos
subplot(2,1,1)

% Plota o espectro do primeiro sinal
plot(abs(X1))

% Seleciona o segundo gráfico
subplot(2,1,2)

% Plota o espectro do segundo sinal
plot(abs(X2))


% Com baixa taxa de amostragem ocorre aliasing, fazendo a frequência parecer menor do que realmente é. Isso acontece porque a condição de Nyquist não foi satisfeita.