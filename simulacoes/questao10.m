% Limpa variáveis e fecha gráficos
clear;
clc;
close all;

% Carrega o arquivo de áudio
[x, fs] = audioread('audio.ogg');

% Se o áudio for estéreo, converte para mono
x = mean(x,2);

% Cria o vetor de tempo
t = (0:length(x)-1)/fs;

% Calcula a FFT do sinal
X = fft(x);

% Calcula o eixo de frequência
f = (0:length(X)-1)*(fs/length(X));

% Plota o sinal no domínio do tempo
subplot(2,1,1)
plot(t,x)
title('Sinal de áudio no domínio do tempo')
xlabel('Tempo (s)')
ylabel('Amplitude')

% Plota o espectro de frequência
subplot(2,1,2)
plot(f,abs(X))
title('Espectro do sinal de áudio')
xlabel('Frequência (Hz)')
ylabel('Magnitude')

% Limita o eixo para melhor visualização
xlim([0 fs/2])

% O sinal de áudio apresentou maior concentração de energia em baixas frequências, característica comum da voz humana (minha voz: Alô, gravando).
% No domínio do tempo, foi possível observar diferentes variações de amplitude ao longo da gravação.
% Já no espectro de frequência, destacam-se alguns picos principais abaixo de 1000 Hz, indicando as frequências predominantes presentes no áudio.
% A análise espectral permitiu identificar o conteúdo em frequência do sinal e demonstrou a utilidade da FFT no processamento de sinais reais.
