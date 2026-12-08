# Fortnite y Warframe en la X1502VA

## Fortnite

El 2 de diciembre de 2026 Epic activó Easy Anti-Cheat v2 para Linux, en beta.
No es un Fortnite nativo: es el de Windows, por Proton, instalado desde el
Epic Games Launcher. EAC v2 no instala un módulo de kernel. Usa lo que el
kernel ya trae, eBPF, y un servicio que solo vive mientras el juego está abierto.

Para que acepte el equipo:

- Secure Boot encendido, con una clave que Epic reconozca.
- TPM presente.
- Una distro que hayan probado: Ubuntu, Fedora, Bazzite, CachyOS u Omarchy.
  Otra puede funcionar si cumple lo mismo. NOVAOS Lite no cambia el kernel
  para no romper esa clave.
- Guía de Epic: https://www.easy.ac/support/articles#linux-setup

Steam Deck y Steam Machine no entran hoy, porque su Secure Boot no es el que
EAC pide. Los torneos tampoco.

`nova-play` solo lee el estado. Si falta Secure Boot o el TPM, no intenta
entrar. No hay parche, ni ocultar Linux, ni desactivar el anticheat.

La X1502VA lleva Intel Iris Xe, no una gráfica dedicada. Aunque EAC deje
pasar, el juego va justo: preset bajo o 720p.

## Warframe

Steam app `230410`. ProtonDB lo tiene en Gold (diciembre 2026) y Steam lo
marca Verified en Deck. Multijugador incluido. Si el ratón se queda pegado,
hay que jugar en ventana sin bordes.

```sh
nova-play warframe
```

Eso llama a `steam steam://rungameid/230410`. Hace falta Steam y Proton.
