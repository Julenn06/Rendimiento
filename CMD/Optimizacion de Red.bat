:: Habilitar el escalado de ventana de recepción para permitir el ajuste dinámico
netsh int tcp set global autotuninglevel=normal

:: Habilitar ECN para evitar la pérdida de paquetes en redes congestionadas
netsh int tcp set global ecncapability=enabled

:: Habilitar RSS para distribuir el procesamiento de paquetes entre múltiples núcleos
netsh int tcp set global rss=enabled

:: Habilitar las marcas de hora RFC 1323 para mejorar el cálculo de RTT
netsh int tcp set global timestamps=enabled

:: Ajustar el número máximo de retransmisiones SYN
netsh int tcp set global maxsynretransmissions=3

:: Establecer el control de congestión a 'Cubic' para redes de alta capacidad
::netsh int tcp set global congestionprovider=cubic

:: Habilitar TCP Fast Open para reducir la latencia en el establecimiento de conexiones
netsh int tcp set global fastopen=enabled

:: Ajuste más agresivo de la ventana de recepción para optimizar la red
netsh int tcp set global autotuninglevel=experimental

:: Establecer el número máximo de retransmisiones SYN a 5
netsh int tcp set global maxsynretransmissions=5

:: Ajustar el valor de la retransmisión RTO a 500 ms
netsh int tcp set global initialRto=500