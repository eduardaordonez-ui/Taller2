import numpy as np
import matplotlib.pyplot as plt
import control as ctrl 

# -------------------------------
# Señal arbitraria 1
t1 = np.arange(0, 30.1, 0.1)
u1 = np.zeros_like(t1)

# Tramos de la señal arbitraria 1
u1[(t1 >= 0) & (t1 < 10)] = 0
u1[(t1 >= 10) & (t1 < 20)] = 5
u1[t1 >= 20] = 10

# Función de transferencia con retardo
num = [3]
den = [1, 2, 3]
retardo = 2
G1 = ctrl.tf(num, den)

# Para simular retardo, se puede usar Pade
num_delay, den_delay = ctrl.pade(retardo, 10)  # Aproximación de 10° orden
delay_sys = ctrl.tf(num_delay, den_delay)
G1_delay = ctrl.series(G1, delay_sys)

# Respuesta del sistema
t_out1, y1 = ctrl.forced_response(G1_delay, T=t1, U=u1)

# Gráfica 1
plt.figure()
plt.plot(t1, u1, color=(0, 0.50, 0.55), label='Señal Arbitraria')
plt.plot(t_out1, y1, color=(1, 0.25, 0.8), label='Respuesta del Sistema')
plt.xlabel('Tiempo (s)')
plt.title('Respuesta a señales aleatorias (1)')
plt.legend(loc='best')
plt.grid(True)

# -------------------------------
# Señal arbitraria 2
t2 = np.arange(0, 40.1, 0.1)
u2 = np.zeros_like(t2)

# Tramos de la señal arbitraria 2
u2[(t2 >= 0) & (t2 < 10)] = 0
u2[(t2 >= 10) & (t2 < 20)] = 5
mask = (t2 >= 20) & (t2 < 30)
u2[mask] = np.linspace(15, 25, np.sum(mask))
u2[t2 >= 30] = 25

# Respuesta del sistema
t_out2, y2 = ctrl.forced_response(G1_delay, T=t2, U=u2)

# Gráfica 2
plt.figure()
plt.plot(t2, u2, color=(0, 0.50, 0.55), label='Señal Arbitraria')
plt.plot(t_out2, y2, color=(1, 0.25, 0.8), label='Respuesta del Sistema')
plt.xlabel('Tiempo (s)')
plt.title('Respuesta a señales aleatorias (2)')
plt.legend(loc='best')
plt.grid(True)

plt.show()
