# NOVAOS Lite

Capa pequeña para la **ASUS Vivobook 15 X1502VA** (Core i5, gráficos Iris Xe).
No es un kernel propio. Fortnite con Easy Anti-Cheat v2 pide Secure Boot con una
clave que Epic reconozca y un kernel normal. Un sistema armado aparte no pasa
esa prueba. La base que Epic ya probó es Ubuntu, Fedora, Bazzite, CachyOS u
Omarchy. Encima van estos programas.

Los cinco binarios juntos pesan menos de 80 KB. En reposo, temperatura y
memoria duermen (1 s y 5 s). No hay bandeja de Electron ni servicio de fondo
grande.

| Programa | Qué hace |
| --- | --- |
| `nova-center` | Lee la BIOS y los dispositivos. Compara con la ficha oficial. Prepara la USB de EZ Flash. No flashea el chip. |
| `nova-therm` | Si la CPU pasa el tope (85 °C), baja `max_perf_pct`. Al enfriar, lo devuelve. |
| `nova-islc` | Si queda poca RAM libre y la caché está alta, suelta solo la page cache. Linux no tiene la standby list de Windows. |
| `nova-helper` | Modo silencio, equilibrio o rendimiento, y tope de carga 60/80/100. No escribe la EC. Esta Vivobook no trae NVIDIA. |
| `nova-play` | Dice si Fortnite puede probarse y cómo abrir Warframe por Steam. No toca el anticheat. |

## Juegos

Fortnite, desde el 2 de diciembre de 2026, corre la versión de Windows por
Proton si EAC v2 acepta el equipo. Hace falta Secure Boot, TPM y el launcher
de Epic. No está en Steam. Los torneos no están habilitados. En la Iris Xe
toca bajar calidad o resolución.

Warframe (Steam `230410`) figura en ProtonDB como Gold y en Steam Deck como
Verified. Se abre con Proton, sin trampas.

```sh
nova-play check
nova-play fortnite
nova-play warframe
```

## En el portátil

```sh
sudo make install
nova-center compare
nova-therm run
nova-islc run
nova-helper mode silencio
nova-helper charge 80
```

`nova-therm` y `nova-islc` necesitan root para escribir. Sin root solo informan.

La BIOS del X1502VA sigue el camino de [docs/EZ-FLASH.md](docs/EZ-FLASH.md).
La última de la ficha (6 dic 2026) es la 306 para EZ Flash.

```sh
make check
```
