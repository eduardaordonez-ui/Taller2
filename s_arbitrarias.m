% Señal arbitraria 1
t_1 = 0:0.1:30;   % Tiempo de la señal
u_1 = zeros(size(t_1));  % Mismo tamaño

% Tramos de la señal arbitraria 1
u_1(t_1 >= 0 & t_1 < 10) = 0;
u_1(t_1 >= 10 & t_1 < 20) = 5;
u_1(t_1 >= 20) = 10;

% Funcion de Transferencia con retardo
numerador = [3];
denominador = [1 2 3];
retardo = 2;
G_1 = tf(numerador, denominador, "InputDelay", retardo); 


% Respuesta del sistema
Respuesta_sis_1 = lsim(G_1, u_1, t_1);

% Gráfica 1
figure
hold on

h1 = plot(t_1, u_1, 'Color', [0, 0.50, 0.55]);
h2 = plot(t_1, Respuesta_sis_1, 'Color', [1, 0.25, 0.8]);

xlabel('Tiempo (s)')
title('Respuesta a señales aleatorias')

legend([h1 h2], {'Señal Arbitraria', 'Respuesta del Sistema'}, ...
       'Location', 'best');
   
grid on;

   
% Señal arbitraria 2
t_2 = 0:0.1:40;   % Tiempo de la señal
u_2 = zeros(size(t_2));  % Mismo tamaño

% Tramos de la señal arbitraria 2
u_2(t_2 >= 0 & t_2 < 10) = 0;
u_2(t_2 >= 10 & t_2 < 20) = 5;
u_2(t_2 >= 20 & t_2 < 30) = linspace(15,25);
u_2(t_2 >= 30) = 25;


% Respuesta del sistema
Respuesta_sis_2 = lsim(G_1, u_2, t_2);

% Gráfica 2
figure
hold on

h3 = plot(t_2, u_2, 'Color', [0, 0.50, 0.55]);
h4 = plot(t_2, Respuesta_sis_2, 'Color', [1, 0.25, 0.8]);

xlabel('Tiempo (s)')
title('Respuesta a señales aleatorias')

legend([h3 h4], {'Señal Arbitraria', 'Respuesta del Sistema'}, ...
       'Location', 'best');
   
grid on;


% Señal arbitraria 3
t_3 = 0:0.1:60;   % Tiempo de la señal
u_3 = zeros(size(t_3));  % Mismo tamaño

% Tramos de la señal arbitraria 3
u_3(t_3 >= 0 & t_3 < 10) = linspace(0,15);
u_3(t_3 >= 10 & t_3 < 20) = linspace(15,10);
u_3(t_3 >= 20 & t_3 < 30) = 10;
u_3(t_3 >= 30 & t_3 < 40) = 25;
u_3(t_3 >= 40 & t_3 < 50) = 25 + 5*sin(pi*(t_3(t_3 >= 40 & t_3 < 50) - 40)/10);
u_3(t_3 >= 50) = 25;


% Respuesta del sistema
Respuesta_sis_3 = lsim(G_1, u_3, t_3);

% Gráfica 2
figure
hold on

h5 = plot(t_3, u_3, 'Color', [0, 0.50, 0.55]);
h6 = plot(t_3, Respuesta_sis_3, 'Color', [1, 0.25, 0.8]);

xlabel('Tiempo (s)')
title('Respuesta a señales aleatorias')

legend([h5 h6], {'Señal Arbitraria', 'Respuesta del Sistema'}, ...
       'Location', 'best');
   
grid on;


% Señal arbitraria 4
t_4 = 0:0.1:50;   % Tiempo de la señal
u_4 = zeros(size(t_4));  % Mismo tamaño

% Tramos de la señal arbitraria 4
u_4(t_4 >= 0 & t_4 < 5) = 0;
u_4(t_4 >= 5 & t_4 < 10) = linspace(0,5, 50);
u_4(t_4 >= 10 & t_4 < 20) = 5;
u_4(t_4 >= 20 & t_4 < 30) = 10;
u_4(t_4 >= 30 & t_4 < 50) = linspace(25,15, 200);


% Respuesta del sistema
Respuesta_sis_4 = lsim(G_1, u_4(:), t_4);

% Gráfica 4
figure
hold on

h7 = plot(t_4, u_4, 'Color', [0, 0.50, 0.55]);
h8 = plot(t_4, Respuesta_sis_4, 'Color', [1, 0.25, 0.8]);

xlabel('Tiempo (s)')
title('Respuesta a señales aleatorias')

legend([h7 h8], {'Señal Arbitraria', 'Respuesta del Sistema'}, ...
       'Location', 'best');
   
grid on;
