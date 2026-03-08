# Repositório de casa

Ótima ideia 👍
Vamos criar um **script mais completo** que transforme o Linux/Raspberry em um **servidor de impressão universal plug-and-play**, suportando:

* impressoras **laser antigas HP** (firmware automático)
* impressoras **jato de tinta**
* impressoras **USB de qualquer marca**
* compartilhamento automático para rede

Ele usará:

* CUPS → servidor de impressão
* Avahi → descoberta automática Linux/Mac
* Samba → descoberta automática Windows
* HPLIP → suporte completo HP
* Gutenprint → drivers jato de tinta

Esse script cria **fila automática para praticamente qualquer impressora USB**.

---

# Script profissional – servidor de impressão universal


---

# Como usar

### 1️⃣ criar o script

```bash
nano universal-print-server.sh
```

---

### 2️⃣ dar permissão

```bash
chmod +x universal-print-server.sh
```

---

### 3️⃣ executar

```bash
./universal-print-server.sh
```

---

# O que acontece automaticamente

Quando você conecta uma impressora USB:

1️⃣ sistema detecta
2️⃣ cria fila no **CUPS**
3️⃣ envia firmware para HP antigas
4️⃣ compartilha na rede

Ela aparece automaticamente em:

* Windows
* Linux
* Mac

---

# Tipos de impressoras suportadas

Laser:

* HP LaserJet 1010
* HP LaserJet 1020

Jato de tinta:

* Epson
* Canon
* Brother
* HP Inkjet

Multifunção HP via **HPLIP** também funcionam.

---


