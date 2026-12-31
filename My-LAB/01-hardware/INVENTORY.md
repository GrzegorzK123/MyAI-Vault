# Hardware Inventory

## 1. Servers and NAS

| ID   | Maszyna (krótki opis)                 |
| ---- | ------------------------------------- |
| BM01 | Dell Precision Tower 3420 · i5-7600  |
| BM02 | PC · Threadripper 3970X · RTX 3080    |
| BM03 | Dell PowerEdge R720                   |
| BM04 | Dell PowerEdge C6100                  |
| BM05 | Dell PowerEdge C6100                  |
| BM06 | Dell PowerEdge C6100                  |
| BM07 | Dell PowerEdge C6100                  |
| NAS01 | QNAP EP1279U-RP · 12 × 3 TB SATA HDD |

### BM01 — Dell Precision Tower 3420

- **Status:** CURRENT
- **CPU:** Intel Core i5-7600, Kaby Lake, 4 rdzenie / 4 wątki, 3,5 GHz bazowo / do 4,1 GHz Turbo, 6 MB cache, TDP 65 W, LGA1151.
- **Pamięć CPU:** dwa kanały DDR4-2400; maksymalnie 64 GB według specyfikacji procesora.
- **Grafika:** zintegrowana Intel HD Graphics 630.
- **RAM:** 16 GB.
- **Dyski:** 500 GB NVMe (Samsung SSD 970 EVO Plus); 2 TB (ADATA SX8200PNP).
- **Sieć:** 1 × 1GbE, 2 × 2.5GbE.
- **Specyfikacja CPU:** [Intel Core i5-7600](https://www.intel.com/content/www/us/en/products/sku/97150/intel-core-i57600-processor-6m-cache-up-to-4-10-ghz/specifications.html).

### BM02 — PC

- **Status:** CURRENT
- **CPU:** AMD Ryzen Threadripper 3970X, Zen 2 (Castle Peak), 32 rdzenie / 64 wątki, 3,7 GHz bazowo / do 4,5 GHz boost, 144 MB łącznej pamięci cache, TDP 280 W, sTRX4.
- **Pamięć CPU:** cztery kanały DDR4, do 3200 MT/s; PCIe 4.0.
- **RAM:** 128 GB.
- **GPU:** NVIDIA GeForce RTX 3080, 10 GB VRAM.
- **Dyski:** 3 × 4 TB Seagate FireCuda 530 (ZP4000GM30013); 2 × 3 TB WDC (WDC30EFRX-68EUZN0).
- **Specyfikacja CPU:** [AMD Ryzen Threadripper 3970X](https://www.amd.com/en/support/downloads/drivers.html/processors/ryzen-threadripper/ryzen-threadripper-3000-series/amd-ryzen-threadripper-3970x.html).

### BM03 — Dell PowerEdge R720

- **Status:** AVAILABLE
- **CPU, RAM, GPU, dyski i sieć:** konfiguracja do uzupełnienia / weryfikacji.

### BM04 — Dell PowerEdge C6100

- **Status:** AVAILABLE
- **CPU, RAM, GPU, dyski i sieć:** konfiguracja do uzupełnienia / weryfikacji.

### BM05 — Dell PowerEdge C6100

- **Status:** AVAILABLE
- **CPU, RAM, GPU, dyski i sieć:** konfiguracja do uzupełnienia / weryfikacji.

### BM06 — Dell PowerEdge C6100

- **Status:** AVAILABLE
- **CPU, RAM, GPU, dyski i sieć:** konfiguracja do uzupełnienia / weryfikacji.

### BM07 — Dell PowerEdge C6100

- **Status:** AVAILABLE
- **CPU, RAM, GPU, dyski i sieć:** konfiguracja do uzupełnienia / weryfikacji.

### NAS01 — QNAP EP1279U-RP

- **Status:** AVAILABLE
- **RAM:** 4 GB DDR3.
- **Dyski:** 12 × 3 TB SATA HDD.
- **Pojemność surowa:** 36 TB.
- **Sieć:** do uzupełnienia / weryfikacji.

## 2. Others (ex. notebooks)
| ID    | Manufacturer | Model            | GPU | RAM  | HDD | SSD |
| ----- | ------------ | ---------------- | --- | ---- | --- | --- |
| NOT01 | ASUS         | GeForce RTX 3080 |     |      |     |     |
| NOT02 | DELL         | Latitude E6510   |     | 8 GB |     |     |

## 3. GPUs

| ID    | Manufacturer | Model            | VRAM  | Assigned Node | Status    |
| ----- | ------------ | ---------------- | ----- | ------------- | --------- |
| GPU01 | NVIDIA       | GeForce RTX 3080 | 12 GB | BM02          | CURRENT   |
| GPU02 | NVIDIA       | Quadro P1000     | 4 GB  |               | AVAILABLE |

## 4. Network Equipment

| ID    | Category   | Manufacturer | Model                                                 | Ports                | Speed / Features | Management IP | Status    | Others                            |
| ----- | ---------- | ------------ | ----------------------------------------------------- | -------------------- | ---------------- | ------------- | --------- | --------------------------------- |
| RTR01 | Router     | DrayTek      | `Vigor2926Lac`<br>`3.9.9.12`<br>`2025-08-12 13:49:07` | 6<br>(4 LAN + 2 WAN) | 1GbE             |               | CURRENT   | 1 × USB 2.0<br>1 × slot SIM (LTE) |
| SW01  | Switch     | Cisco        | `SG300-28`                                            | 28                   |                  |               | CURRENT   |                                   |
| SW02  | PoE Switch | Cisco        | `SF300-24PP`                                          | 24                   | PoE              |               | CURRENT   |                                   |
| SW03  | Switch     | Cisco        | `Catalyst 2950G`                                      |                      |                  |               | AVAILABLE |                                   |
| SW04  | Switch     | Linksys      | `SRW2016`                                             | 16                   |                  |               | AVAILABLE |                                   |

## 5. Status Legend

- CURRENT — currently operating.
    
- AVAILABLE — available for use.
    
- PLANNED — intended for deployment.
    
- PROPOSED — under consideration.
    
- UNKNOWN — configuration not verified.
    
- DEPRECATED — retired by explicit decision.
    

## 6. Notes

- All available hardware is potentially part of MOJ-LAB.
    
- Legacy hardware, including Dell PowerEdge 2950, remains in scope.
    
-  indicates information requiring verification.
    
- Update this inventory whenever hardware configuration changes.
