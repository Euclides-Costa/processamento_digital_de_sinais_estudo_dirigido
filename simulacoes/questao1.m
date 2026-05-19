% Define o número total de amostras do sinal
N = 128;

% Cria o vetor de índices das amostras de 0 até N-1
n = 0:N-1;

% Define a frequência normalizada da senoide
f0 = 0.1;

% Gera o sinal senoidal discreto
x = sin(2*pi*f0*n);

% Calcula a FFT do sinal
X = fft(x);

% Cria o eixo de frequência normalizada
f = (0:N-1)/N;

% Divide a janela gráfica em 2 linhas e 1 coluna
% Seleciona o primeiro gráfico
subplot(2,1,1)

% Plota o sinal no domínio do tempo
plot(n,x)

title('Sinal no domínio do tempo')

% Seleciona o segundo gráfico
subplot(2,1,2)

% Plota o módulo do espectro do sinal
plot(f,abs(X))

title('Espectro do sinal')

% O espectro apresenta um pico na frequência normalizada próxima de 0,1, indicando a frequência dominante da senoide.