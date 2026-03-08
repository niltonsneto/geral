#!/bin/bash

echo "Instalando servidor de impressao universal..."

sudo apt update

sudo apt install -y \
cups \
avahi-daemon \
samba \
printer-driver-all \
printer-driver-gutenprint \
printer-driver-foo2zjs \
cups-filters \
hplip \
hplip-data

echo "Adicionando usuario ao grupo lpadmin..."

sudo usermod -aG lpadmin $USER

echo "Configurando CUPS..."

sudo cupsctl --share-printers
sudo cupsctl --remote-admin
sudo cupsctl --remote-any

echo "Criando script de autodeteccao..."

sudo bash -c 'cat > /usr/local/bin/auto-printer.sh <<EOF
#!/bin/bash

sleep 5

DEVICE=\$(lpinfo -v | grep usb | head -n1 | awk "{print \\\$2}")

if [ ! -z "\$DEVICE" ]; then

    MODEL=\$(lpinfo -m | head -n1 | awk "{print \\\$1}")

    NAME="USB_Printer_\$(date +%s)"

    echo "Instalando impressora: \$DEVICE"

    lpadmin -p \$NAME -E -v \$DEVICE -m everywhere

    cupsaccept \$NAME
    cupsenable \$NAME

fi

# firmware automatico HP antigas
/usr/sbin/foo2zjs-loadfw -f /usr/share/foo2zjs/firmware/sihp1010.dl 2>/dev/null

EOF'

sudo chmod +x /usr/local/bin/auto-printer.sh

echo "Criando regra udev..."

sudo bash -c 'cat > /etc/udev/rules.d/99-auto-printer.rules <<EOF
ACTION=="add", SUBSYSTEM=="usb", RUN+="/usr/local/bin/auto-printer.sh"
EOF'

echo "Configurando Samba..."

sudo bash -c 'cat >> /etc/samba/smb.conf <<EOF

[printers]
comment = Network Printers
path = /var/spool/samba
printable = yes
browseable = yes
guest ok = yes
read only = yes

EOF'

sudo mkdir -p /var/spool/samba
sudo chmod 1777 /var/spool/samba

echo "Reiniciando servicos..."

sudo systemctl restart cups
sudo systemctl restart avahi-daemon
sudo systemctl restart smbd

sudo systemctl enable cups
sudo systemctl enable avahi-daemon
sudo systemctl enable smbd

IP=$(hostname -I | awk '{print $1}')

echo ""
echo "Servidor de impressao pronto!"
echo ""
echo "Painel de administracao:"
echo "http://$IP:631"
