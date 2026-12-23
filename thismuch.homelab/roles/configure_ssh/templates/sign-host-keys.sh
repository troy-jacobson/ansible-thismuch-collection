#! /bin/bash

HOST_KEYS=/etc/ssh/ssh_host_*_key
HOST_SIGN_USER=ssh-sign-host-keys
HOST_SIGN_TOKEN=qHwrFUmadInnwDi0lEpiGoNOukT2fX6jnaZEjdr1SfAQipcbOWBZ5sadfqx0

for kf in $HOST_KEYS; do
  if ! [[ -f $kf-cert.pub ]] || [[ $kf -nt $kf-cert.pub ]]; then
    curl -F "identity=$( hostname -f )" -F "public-cert=@$kf.pub" https://cert-server.thismuch.me/host -X POST -u $HOST_SIGN_USER:$HOST_SIGN_TOKEN -o {{ ssh_aux_config_dir }}/$(basename $kf)-cert.pub
  fi
done