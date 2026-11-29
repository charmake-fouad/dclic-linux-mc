#!/bin/bash


echo "=== verification du service SSH ==="
systemctl status ssh | grep -E "Active|running|failed"


echo "=== Connexions SSH active ==="
ss -tnp |grep :22


echo "=== Dernières connexions ==="
tail -5 /var/log/auth.log
