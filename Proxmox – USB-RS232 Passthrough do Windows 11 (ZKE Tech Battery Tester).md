## 1. Cel

Podłączenie testera akumulatorów ZKE Tech do maszyny wirtualnej Windows 11 działającej na Proxmox VE.

Połączenie realizowane jest przez adapter USB-RS232 z układem CH340 (QinHeng).

**Schemat połączenia:**

```
ZKE Tech Battery Tester
        |
        | RS232
        |
USB-RS232 Adapter (CH340)
        |
        | USB
        |
BM02 (Proxmox VE)
        |
        | USB Passthrough
        |
VM 898 - win11-zketech
        |
        |
Windows 11
        |
        |
COMx
```

## 2. Środowisko

|Element|Konfiguracja|
|---|---|
|Hypervisor|Proxmox VE|
|Host|BM02|
|VMID|898|
|Nazwa VM|win11-zketech|
|System gościa|Windows 11|
|Adapter USB-RS232|QinHeng CH340|
|USB Vendor ID (VID)|`1a86`|
|USB Product ID (PID)|`7523`|
|Urządzenie Linux|`/dev/ttyUSB0`|
|Identyfikator urządzenia|`usb-1a86_USB_Serial-if00-port0`|

## 3. Krok 1 – Podłączenie fizyczne

Podłączyć tester ZKE Tech do adaptera USB-RS232, a następnie adapter do portu USB serwera BM02.

Włączyć tester.

## 4. Krok 2 – Weryfikacja wykrycia USB przez Proxmox

Zalogować się do Shell hosta BM02.

Wykonać:

```
lsusb
```

Oczekiwany wynik:

```
ID 1a86:7523 QinHeng Electronics CH340 serial converter
```

Identyfikacja:

- `1a86` – Vendor ID (VID).
    
- `7523` – Product ID (PID).
    

## 5. Krok 3 – Weryfikacja sterownika Linux

Wykonać:

```
dmesg | grep -iE 'ch34|ttyUSB|usbserial'
```

Oczekiwany wynik:

```
usbcore: registered new interface driver ch341
usbserial: USB Serial support registered for ch341-uart
ch341 5-4:1.0: ch341-uart converter detected
usb 5-4: ch341-uart converter now attached to ttyUSB0
```

Oznacza to, że:

- Linux rozpoznał układ CH340.
    
- Sterownik `ch341` został poprawnie załadowany.
    
- Utworzone zostało urządzenie `/dev/ttyUSB0`.
    

Nie trzeba instalować dodatkowego sterownika CH340 na Proxmox.

## 6. Krok 4 – Identyfikacja urządzenia szeregowego

Wykonać:

```
ls -l /dev/serial/by-id/
```

Oczekiwany wynik:

```
usb-1a86_USB_Serial-if00-port0 -> ../../ttyUSB0
```

Jest to trwały identyfikator urządzenia USB, niezależny od numeru `ttyUSB`.

## 7. Krok 5 – Ustalenie VMID

Wykonać:

```
qm list
```

Zidentyfikować maszynę Windows 11:

```
VMID 898
NAME win11-zketech
```

## 8. Krok 6 – Weryfikacja konfiguracji VM

Wykonać:

```
qm config 898
```

Sprawdzić istniejące przypisania urządzeń USB, aby uniknąć konfliktów.

W naszym przypadku VM nie miała wcześniej skonfigurowanego USB passthrough.

## 9. Krok 7 – Przekazanie USB do Windows 11

Wykonać na BM02:

```
qm set 898 --usb0 host=1a86:7523
```

Polecenie przypisuje adapter USB CH340 bezpośrednio do maszyny wirtualnej.

**Ważne:** VM była uruchomiona. Urządzenie zostało podłączone bez konieczności restartowania Windows 11.

## 10. Krok 8 – Weryfikacja w Windows 11

Otworzyć Menedżer urządzeń:

```
Win + R
devmgmt.msc
```

Rozwinąć:

```
Ports (COM & LPT)
```

Sprawdzić obecność urządzenia:

```
USB-SERIAL CH340 (COMx)
```

Windows rozpoznał adapter i udostępnił go jako port COM.

Jeżeli urządzenie nie zostanie rozpoznane, należy sprawdzić sterownik CH340 dla Windows.

## 11. Konfiguracja końcowa

|Parametr|Wartość|
|---|---|
|Host Proxmox|BM02|
|VMID|898|
|VM|win11-zketech|
|USB VID|`1a86`|
|USB PID|`7523`|
|Adapter|CH340|
|Linux device|`/dev/ttyUSB0`|
|Windows device|COMx|
|Passthrough|USB Device (VID/PID)|

## 12. Przydatne polecenia diagnostyczne

Wszystkie poniższe polecenia wykonujemy na hoście Proxmox BM02.

**Lista urządzeń USB:**

```
lsusb
```

**Wykrywanie adaptera CH340:**

```
dmesg | grep -iE 'ch34|ttyUSB|usbserial'
```

**Lista urządzeń szeregowych:**

```
ls -l /dev/ttyUSB*
```

**Trwałe identyfikatory urządzeń:**

```
ls -l /dev/serial/by-id/
```

**Konfiguracja VM:**

```
qm config 898
```

**Lista maszyn wirtualnych:**

```
qm list
```

**Weryfikacja przypisania USB:**

```
qm config 898 | grep usb
```

## 13. Ważne uwagi eksploatacyjne

1. Adapter musi być fizycznie podłączony do BM02.
    
2. USB passthrough jest przypisany do konkretnego hosta Proxmox.
    
3. VM korzystająca z urządzenia musi działać na BM02.
    
4. Przy migracji VM na BM01 fizyczny adapter nie będzie dostępny.
    
5. Przy ponownym podłączeniu adaptera warto sprawdzić, czy Proxmox nadal go rozpoznaje.
    
6. Jeśli do hosta zostanie podłączonych kilka identycznych adapterów CH340, warto rozważyć przypisanie konkretnego portu USB zamiast samego VID/PID.
    

---

## 14. Rezultat

**STATUS: DZIAŁA**

Tester ZKE Tech został poprawnie podłączony do Windows 11 działającego jako VM na Proxmox VE.

Zastosowano USB passthrough, bezpośrednio przekazując adapter CH340 z hosta BM02 do VM 898.

Nie było konieczne:

- instalowanie dodatkowych sterowników na Proxmox;
    
- konfigurowanie ręcznego przekazywania `/dev/ttyUSB0`;
    
- restartowanie VM;
    
- stosowanie GPU passthrough.
    

**Data konfiguracji:** 2026-12-26