#!/usr/bin/env bash
# Crea una AUTORIDAD DE CERTIFICACIÓN (CA) propia y, con ella,
# un certificado firmado para cada sitio.
# Uso:  sudo bash scripts/crear-certificados.sh
set -euo pipefail

DIR=/etc/ssl/secure-stack
mkdir -p $DIR
chmod 755 $DIR

# 1. Autoridad de certificación propia (válida 5 años)
if [ ! -f $DIR/ca-secure-stack.key ]; then
    openssl req -x509 -newkey rsa:4096 -sha256 -days 1825 -nodes \
        -keyout $DIR/ca-secure-stack.key -out $DIR/ca-secure-stack.crt \
        -subj "/C=ES/O=Secure Stack/CN=Secure Stack CA"
fi

# crea la clave y el certificado de un dominio
crear_certificado() {
    local NOMBRE=$1     
    local DOMINIOS=$2   
    local CN=$3         

    # Clave privada + petición de firma
    openssl req -newkey rsa:2048 -nodes \
        -keyout $DIR/$NOMBRE.key -out $DIR/$NOMBRE.csr \
        -subj "/C=ES/O=Secure Stack/CN=$CN"

    # certificado (válido 825 días)
    openssl x509 -req -in $DIR/$NOMBRE.csr -sha256 -days 825 \
        -CA $DIR/ca-secure-stack.crt -CAkey $DIR/ca-secure-stack.key -CAcreateserial \
        -extfile <(printf "subjectAltName=%s\nextendedKeyUsage=serverAuth" "$DOMINIOS") \
        -out $DIR/$NOMBRE.crt

    rm $DIR/$NOMBRE.csr
    chmod 600 $DIR/$NOMBRE.key 
}

# 2. Un certificado por sitio
crear_certificado sitio-a     "DNS:sitio-a.test,DNS:www.sitio-a.test" sitio-a.test
crear_certificado sitio-b     "DNS:sitio-b.test,DNS:www.sitio-b.test" sitio-b.test
crear_certificado por-defecto "DNS:servidor-por-defecto"              servidor-por-defecto
chmod 600 $DIR/ca-secure-stack.key
echo "Certificados creados en $DIR"
ls -l $DIR