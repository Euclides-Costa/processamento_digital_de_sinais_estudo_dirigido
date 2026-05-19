% Cria o vetor de índices
n = 0:20;

% Calcula a resposta ao impulso do sistema
h = (0.8).^n;

% Plota a resposta ao impulso
stem(n,h)

title('Resposta ao impulso')




% A sequência decresce ao longo do tempo, indicando que o sistema é estável, pois o polo está dentro do círculo unitário.





% O espectro permite identificar a frequência principal do sinal mesmo na presença de ruído. Isso demonstra como a análise espectral auxilia na identificação de padrões e componentes relevantes em sinais reais.