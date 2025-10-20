
% Funcion de Transferencia
numerador = [3];
denominador = [1 2 3];
retardo = 2;
G_1 = tf(numerador, denominador);   %Función de trasnferencia sin retardo
G_2 = tf(numerador, denominador, "InputDelay", retardo);  %Función de trasnferencia con retardo


% Respuesta al sistema
%impulse (G_2)
%step(G_2)


% Gráficas 
[y_1,t_1] = impulse(G_2);  % Señal impulso
[y_2,t_2] = step(G_2);     % Señal escalón


%Valores Máximos
max_y1 = max(y_1);
t_max_y1 = t_1(find(y_1 == max_y1));

max_y2 = max(y_2);
t_max_y2 = t_1(find(y_2 == max_y2));

hold on

h1 = plot(t_1,y_1, 'Color', [0, 0.50, 0.55]);   
h2 = plot(t_2,y_2, 'Color', [1, 0.25, 0.8]);   
h3 = plot(t_max_y1, max_y1, 'bx');
h4 = plot(t_max_y2, max_y2, 'rx');

xlabel('Tiempo (s)')
title('Respuesta a señales típicas')

legend([h1 h2 h3 h4], {'Entrada Señal Impulso', 'Entrada Señal Escalón', 'Valor máximo con la señal de impulso', 'Valor máximo con la señal escalón'}, ...
       'Location', 'best');
   
grid on;