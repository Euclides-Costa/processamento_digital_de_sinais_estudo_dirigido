% Define o primeiro número de amostras
N1 = 64;

% Define o segundo número de amostras
N2 = 256;

% Cria os vetores de índices
n1 = 0:N1-1;
n2 = 0:N2-1;

% Gera o primeiro sinal
x1 = sin(2*pi*0.2*n1);

% Gera o segundo sinal
x2 = sin(2*pi*0.2*n2);

% Calcula a FFT do primeiro sinal
X1 = fft(x1);

% Calcula a FFT do segundo sinal
X2 = fft(x2);

% Divide a janela gráfica
subplot(2,1,1)

% Plota o espectro do primeiro sinal
plot(abs(X1))

% Seleciona o segundo gráfico
subplot(2,1,2)

% Plota o espectro do segundo sinal
plot(abs(X2))

% O sinal com maior número de amostras possui melhor resolução espectral, permitindo identificar frequências com mais precisão.