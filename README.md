# Laboratorio VirtualBox + Vagrant

Este repositorio contiene un laboratorio automatizado con VirtualBox y Vagrant, pensado para entornos de pruebas de red con múltiples LANs y un router OpenWRT.

## Requisitos

- Linux host con VirtualBox instalado.
- Vagrant instalado en el host.
- Conectividad para descargar las cajas base (boxes) la primera vez.

## Componentes del laboratorio

- **OpenWRT** (router) con 3 interfaces de red.
- **Ubuntu Server 22.04** en una LAN exclusiva.
- **Windows 10** en otra LAN exclusiva.
- **Windows Server 2022** en otra LAN exclusiva.

OpenWRT enruta tráfico entre las LANs sin NAT por defecto (hay un comentario en el script de provisión si quieres habilitar NAT).

## Estructura

- `lab.sh`: script principal que ejecuta el laboratorio.
- `Vagrantfile`: definición del laboratorio, escalable mediante variables de entorno.
- `scripts/openwrt-provision.sh`: configuración de red, DHCP y firewall de OpenWRT.

## Uso rápido

```bash
# (Opcional) ajustar cantidad de máquinas
export UBUNTU_COUNT=2
export WIN10_COUNT=1
export WIN2022_COUNT=1

# Ejecutar el laboratorio
./lab.sh
```

## Personalización

Puedes cambiar las cajas base si ya tienes plantillas propias en VirtualBox o un catálogo interno:

```bash
export UBUNTU_BOX="mi/ubuntu-jammy"
export WIN10_BOX="mi/windows-10"
export WIN2022_BOX="mi/windows-2022"
export OPENWRT_BOX="mi/openwrt"
./lab.sh
```

Para generar el Vagrantfile sin iniciar las máquinas:

```bash
./lab.sh --no-up
# luego
vagrant up
```

## Notas de red

- Se crean tres redes internas de VirtualBox:
  - `lan-ubuntu` (10.10.10.0/24)
  - `lan-win10` (10.10.20.0/24)
  - `lan-win2022` (10.10.30.0/24)
- OpenWRT entrega DHCP en cada LAN y enruta entre ellas.
- NAT está desactivado por defecto. Puedes activarlo editando `scripts/openwrt-provision.sh`.
