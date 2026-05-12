#!/bin/bash

echo "criando diretorios..."

mkdir /morett
mkdir /almeida
mkdir /nery
mkdir /damata

echo "criando os grupos..."

groupadd GRP-MOR
groupadd GRP-ALM
groupadd GRP-NER
groupadd GRP-DMT

echo "criando usuarios..."

useradd walmir -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-MOR
useradd angelica -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-MOR

useradd fatima -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ALM
useradd jandira -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-ALM

useradd elaine -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-NER
useradd giovanna -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-NER

useradd batore -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-DMT
useradd sueli -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-DMT

echo "fornecendo as permissões..."

chown root:GRP-MOR /morett
chown root:GRP-ALM /almeida
chown root:GRP-NER /nery
chown root:GRP-DMT /damata

chmod 770 /morett
chmod 770 /almeida
chmod 770 /nery
chmod 770 /damata
