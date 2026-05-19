% Define o número de amostras
N = 128;

% Cria o vetor de índices
n = 0:N-1;

% Gera o sinal senoidal
x = sin(2*pi*0.13*n);

% Calcula a FFT do sinal sem janela
X1 = fft(x);

% Cria a janela de Hamming
w = hamming(N)';

% Aplica a janela ao sinal
xw = x .* w;

% Calcula a FFT do sinal janelado
X2 = fft(xw);

% Divide a janela gráfica
subplot(2,1,1)

% Plota o espectro sem janela
plot(abs(X1))


title('Sem janela')

% Seleciona o segundo gráfico
subplot(2,1,2)

% Plota o espectro com janela
plot(abs(X2))

title('Com janela Hamming')



% O janelamento reduz o vazamento espectral, deixando o espectro mais concentrado na frequência principal.