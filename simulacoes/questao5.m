% Define o número de amostras
N = 128;

% Cria o vetor de índices
n = 0:N-1;

% Gera o sinal senoidal com ruído aleatório
x = sin(2*pi*0.2*n) + 0.5*randn(1,N);

% Calcula a FFT do sinal
X = fft(x);

% Divide a janela gráfica
subplot(2,1,1)

% Plota o sinal no domínio do tempo
plot(n,x)

% Seleciona o segundo gráfico
subplot(2,1,2)

% Plota o espectro do sinal
plot(abs(X))

% O ruído dificulta a identificação da frequência principal, mas ainda é possível observar um pico dominante próximo de 0,2.