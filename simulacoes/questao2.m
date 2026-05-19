% Define o número total de amostras do sinal
N = 128;

% Cria o vetor de índices das amostras
n = 0:N-1;

% Gera a primeira senoide com frequência normalizada 0.1
x1 = sin(2*pi*0.1*n);

% Gera a segunda senoide com frequência normalizada 0.3
x2 = sin(2*pi*0.3*n);

x = x1 + x2;

% Calcula a FFT do sinal resultante
X = fft(x);

% Cria o eixo de frequência normalizada
f = (0:N-1)/N;

% Divide a janela gráfica em 2 linhas e 1 coluna
% Seleciona o primeiro gráfico
subplot(2,1,1)

% Plota o sinal no domínio do tempo
plot(n,x)

% Seleciona o segundo gráfico
subplot(2,1,2)

% Plota o módulo do espectro do sinal
plot(f,abs(X))

% O espectro apresenta dois picos distintos nas frequências 0,1 e 0,3. Isso mostra que o domínio da frequência permite identificar componentes que não são facilmente percebidas no domínio do tempo.