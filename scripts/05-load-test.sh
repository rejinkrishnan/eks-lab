#!/bin/bash

kubectl -n eks-lab run -i --tty load-generator \
  --rm --image=busybox \
  --restart=Never -- \
  /bin/sh -c "while true; do wget -q -O- http://podinfo-svc; done"