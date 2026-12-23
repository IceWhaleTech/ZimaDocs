---
title: Guía de reemplazo de la placa base del ZimaCube
description: "Guía paso a paso para retirar la placa base antigua del ZimaCube e instalar una nueva, incluyendo herramientas, notas de seguridad, desconexión de cables, transferencia de componentes y verificación posterior."
type: Docs
tip: No elimines este bloque de Front Matter. El campo description se utiliza como resumen del artículo; si se deja vacío, se utilizará el primer párrafo.
---

Esta guía se aplica a la serie ZimaCube y explica cómo retirar la placa base antigua e instalar una nueva. Siga los pasos en orden. El disipador de la CPU, los módulos de memoria y el SSD M.2 se retiran de la placa antigua y se instalan en la nueva.

## Herramientas que necesitará

- Destornillador Phillips M3 (para los tornillos de la placa base y del chasis)
- Llave hexagonal H2 (para los tornillos de los paneles laterales)
- Pinzas o una espátula de plástico (recomendado, para hacer palanca en el panel con clip y desconectar conectores pequeños)

## Notas importantes

{% note warn Apague y descargue la energía %}
Antes de reemplazar la placa base, apague el dispositivo y desconecte el cable de alimentación. Espere unos 30 segundos para que se descargue la energía residual y evitar descargas eléctricas o daños en los componentes.
{% endnote %}

{% note warn Protección contra ESD %}
Toque una superficie metálica o use una pulsera antiestática antes de manipular los componentes para evitar dañar la placa base.
{% endnote %}

- Los tornillos de distintas ubicaciones pueden tener longitudes diferentes. Manténgalos ordenados para que cada uno vuelva al lugar correcto.
- Los cables planos (FPC) son frágiles. Despegue la cinta, levante los pestillos y conecte o desconecte con suavidad para evitar rasgar el cable o romper un pestillo.
- Al conectar o desconectar, sujete el conector en sí. Nunca tire de los cables.
- Los cables planos solo se insertan en una orientación. Tome una foto para registrar la orientación antes de retirarlos, alinee con la muesca al reinstalar y nunca fuerce un conector que no encaje.
- Tome fotos del recorrido de los cables y de las posiciones de los conectores antes de desconectarlos, para poder volver a conectarlo todo en el mismo lugar.
- Manipule la placa base por los bordes y evite tocar los contactos dorados o los componentes.

## Pasos de desmontaje

### 1. Apague el dispositivo

1. Apague el dispositivo y desconecte el cable de alimentación.
2. Espere unos 30 segundos para que se descargue la energía residual.

### 2. Abra la tapa superior y retire el deflector frontal

1. Retire los tornillos de fijación de ambos lados del chasis y, a continuación, levante la tapa superior.

![Panel lateral con los cuatro tornillos de fijación marcados con recuadros rojos](/images/zimacube-motherboard-replacement/top-cover-screws.webp)

2. Después de retirar el panel frontal del chasis, desatornille los cuatro tornillos que se muestran en la figura y retire el deflector para reservar espacio para la posterior extracción de la placa base.

![Tapa superior retirada y panel frontal desmontado, con los cuatro tornillos del deflector marcados con recuadros rojos](/images/zimacube-motherboard-replacement/front-baffle-screws.webp)

### 3. Desconecte todos los cables de la placa base

Desconecte cuidadosamente los cables como se muestra en el diagrama: sujete cada conector en lugar de tirar del cable y desatornille los tornillos indicados.

![Placa base con recuadros rojos que marcan el conector de cable plano, el conector de alimentación y los tornillos de fijación](/images/zimacube-motherboard-replacement/disconnect-cables.webp)

### 4. Retire la placa base antigua y transfiera los componentes

1. Levante con cuidado la placa base antigua fuera del chasis.
2. Retire el disipador de la CPU, los módulos de memoria y el SSD M.2 de la placa base antigua y déjelos aparte sobre una superficie libre de electricidad estática.

![La placa base retirada con recuadros rojos que marcan los orificios de los tornillos, la pila de botón y los conectores](/images/zimacube-motherboard-replacement/remove-old-motherboard.webp)

## Instale la nueva placa base

### 1. Instale la nueva placa base

1. Coloque la nueva placa base en su posición, alineando los orificios de los tornillos y los puertos de E/S traseros con las aberturas del chasis.
2. Fíjela con los tornillos de la placa base.

### 2. Vuelva a instalar el disipador, la memoria y el SSD

Instale el SSD M.2, los módulos de memoria y el disipador de la CPU en la nueva placa base.

### 3. Vuelva a conectar todos los cables

1. Vuelva a conectar cada cable en su posición original, usando como referencia las fotos que tomó. Alinee los cables planos con la muesca y nunca fuerce un conector.

### 4. Vuelva a montar el chasis

1. Vuelva a instalar la placa de protección.
2. Encaje de nuevo el panel frontal superior en su sitio.
3. Vuelva a colocar la tapa superior y apriete los tornillos de ambos lados del chasis.

### 5. Encienda y verifique

1. Conecte la alimentación, encienda y confirme que el sistema arranca con normalidad, los ventiladores giran y se detectan todas las unidades.
