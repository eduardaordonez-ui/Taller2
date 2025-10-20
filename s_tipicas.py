import numpy as np
import matplotlib.pyplot as plt
import control as ctrl


# Función de Transferencia
numerador = [3]
denominador = [1, 2, 3]
retardo = 2
G1 = ctrl.tf(numerador, denominador)  # Sin retardo

# Aproximación de Padé
num_delay, den_delay = ctrl.pade(retardo, 20)
delay_sys = ctrl.tf(num_delay, den_delay)
G2 = ctrl.series(G1, delay_sys)   # Con retardo


# Respuesta al impulso y al escalón
t_imp, y_imp = ctrl.impulse_response(G2)
t_step, y_step = ctrl.step_response(G2)


# Valores máximos
max_y1 = np.max(y_imp)
t_max_y1 = t_imp[np.argmax(y_imp)]

max_y2 = np.max(y_step)
t_max_y2 = t_step[np.argmax(y_step)]


# Gráficas
plt.figure()
plt.plot(t_imp, y_imp, color=(0, 0.50, 0.55), label='Entrada Señal Impulso')
plt.plot(t_step, y_step, color=(1, 0.25, 0.8), label='Entrada Señal Escalón')

# Puntos máximos
plt.plot(t_max_y1, max_y1, 'bx', label='Valor máximo impulso')
plt.plot(t_max_y2, max_y2, 'rx', label='Valor máximo escalón')

# Etiquetas
plt.xlabel('Tiempo (s)')
plt.title('Respuesta a señales típicas')
plt.legend(loc='best')
plt.grid(True)

plt.show()

print(G1)
print(G2)
print(delay_sys)