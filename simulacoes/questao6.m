% Define o vetor do sinal
x = [1 2 3 4];

% Obtém o tamanho do sinal
N = length(x);

% Inicializa o vetor da DFT com zeros
X = zeros(1,N);

% Laço para frequência k
for k = 0:N-1
    for n = 0:N-1
        % Calcula a DFT manualmente
        X(k+1) = X(k+1) + x(n+1)*exp(-j*2*pi*k*n/N);
    end
end

% Calcula a FFT usando a função que já existe
X_fft = fft(x);

% Exibe o resultado da DFT manual
disp(X)

% Exibe o resultado da FFT
disp(X_fft)

% Os resultados da DFT manual e da FFT são equivalentes. A diferença está no custo computacional, sendo a FFT muito mais eficiente.