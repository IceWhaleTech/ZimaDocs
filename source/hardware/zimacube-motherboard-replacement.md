---
title: ZimaCube Motherboard Replacement Guide
description: "Step-by-step guide to remove the old ZimaCube motherboard and install a new one, covering tools, safety notes, cable disconnection, component transfer, and post-replacement verification."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

This guide applies to the ZimaCube series and walks through removing the old motherboard and installing a new one. Follow the steps in order. The CPU heatsink, memory modules, and M.2 SSD are removed from the old board and installed onto the new one.

## Tools You Will Need

- M3 Phillips screwdriver (for the motherboard and chassis screws)
- H2 Hex screwdriver (for the side panel screws)
- Tweezers or a plastic spudger (recommended, for prying off the clip-on panel and disconnecting small cables)

## Important Notes

{% note warn Power off and discharge %}
Before replacing the motherboard, power off the device and unplug the power cord. Wait about 30 seconds for residual power to drain, to avoid electric shock or component damage.
{% endnote %}

{% note warn ESD protection %}
Touch a metal surface or wear an anti-static wrist strap before handling components, to avoid damaging the motherboard.
{% endnote %}

- Screws from different locations may differ in length. Keep them sorted so each goes back in the right place.
- The flat cables (FPC) are fragile. Peel the tape, lift the latches, and plug or unplug them gently to avoid tearing the cable or breaking a latch.
- When plugging or unplugging connectors, grip the connector itself. Never pull on the wires.
- The flat cables are keyed and fit only one way. Take a photo to record the orientation before removing them, align with the keyed notch when reinstalling, and never force a connector that will not seat.
- Take photos of the cable routing and connector positions before unplugging, so you can reconnect everything to the same place.
- Handle the motherboard by its edges and avoid touching the gold contacts or components.

## Disassembly Steps

### 1. Power off the device

1. Power off the device and unplug the power cord.
2. Wait about 30 seconds for residual power to drain.

### 2. Open the top cover and remove the front baffle

1. Remove the fixing screws on both sides of the chassis, then lift off the top cover.

![Side panel with the four fixing screws marked with red boxes](/images/zimacube-motherboard-replacement/top-cover-screws.webp)

2. After removing the front panel of the chassis, unscrew the four screws shown in the figure and take off the baffle to reserve space for the subsequent motherboard removal operation.

![Top cover removed and front panel detached, with the four baffle screws marked with red boxes](/images/zimacube-motherboard-replacement/front-baffle-screws.webp)

### 3. Disconnect all cables from the motherboard

Carefully unplug the cables as shown in the diagram — hold each connector rather than pulling the cable itself, and unscrew the indicated screws.

![Motherboard with red boxes marking the flat-cable connector, power connector, and fixing screws](/images/zimacube-motherboard-replacement/disconnect-cables.webp)

### 4. Remove the old motherboard and transfer the components

1. Carefully lift the old motherboard out of the chassis.
2. Remove the CPU heatsink, the memory modules, and the M.2 SSD from the old motherboard, and set them aside on a static-free surface.

![The removed motherboard with red boxes marking the screw holes, coin-cell battery, and connectors](/images/zimacube-motherboard-replacement/remove-old-motherboard.webp)

## Install the New Motherboard

### 1. Install the new motherboard

1. Place the new motherboard into position, aligning the screw holes and the rear I/O ports with the chassis openings.
2. Secure it with the motherboard screws.

### 2. Reinstall the heatsink, memory, and SSD

Install the M.2 SSD, the memory modules, and the CPU heatsink onto the new motherboard.

### 3. Reconnect all cables

1. Reconnect every cable to its original position, using the photos you took as reference. Align flat cables with the keyed notch and never force a connector.

### 4. Reassemble the chassis

1. Reinstall the shield plate.
2. Snap the upper front panel back into place.
3. Replace the top cover and tighten the screws on both sides of the chassis.

### 5. Power on and verify

1. Connect the power, power on, and confirm the system boots normally, the fans spin, and all drives are detected.
