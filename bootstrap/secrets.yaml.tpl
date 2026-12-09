---
apiVersion: v1
kind: Namespace
metadata:
  name: external-secrets
---
apiVersion: v1
kind: Secret
metadata:
  name: onepassword-connect-credentials-secret
  namespace: external-secrets
stringData:
  1password-credentials.json: 'op://Kubernetes/1password/OP_CREDENTIALS_JSON'
---
apiVersion: v1
kind: Secret
metadata:
  name: onepassword-connect-vault-secret
  namespace: external-secrets
stringData:
  token: op://Kubernetes/1password/OP_CONNECT_TOKEN
---
apiVersion: v1
kind: Namespace
metadata:
  name: system
---
apiVersion: v1
kind: Secret
metadata:
  name: cluster-secrets
  namespace: system
  annotations:
    reflector.v1.k8s.emberstack.com/reflection-allowed: "true"
    reflector.v1.k8s.emberstack.com/reflection-auto-enabled: "true"
stringData:
  SECRET_CLOUDFLARE_R2_ID: op://Kubernetes/cloudflare/CLOUDFLARE_ACCOUNT_TAG
  SECRET_VPS_IP: op://Kubernetes/towonel-hub/VPS_IP
  SECRET_DOMAIN: op://Kubernetes/domains/DOMAIN
  SECRET_DOMAIN_AD: op://Kubernetes/domains/DOMAIN_AD
  SECRET_DOMAIN_GUEST: op://Kubernetes/domains/DOMAIN_GUEST
  SECRET_DOMAIN_INT: op://Kubernetes/domains/DOMAIN_INT
  SECRET_DOMAIN_INTERNAL: op://Kubernetes/domains/DOMAIN_INTERNAL
  SECRET_DOMAIN_LAB: op://Kubernetes/domains/DOMAIN_LAB
  SECRET_DOMAIN_SHORT: op://Kubernetes/domains/DOMAIN_SHORT
  SECRET_DOMAIN_PBFA: op://Kubernetes/domains/DOMAIN_PBFA
  SECRET_LDAP_BASE: op://Kubernetes/active-directory/AD_BASE_DN
  SECRET_LDAP_BIND_DN: op://Kubernetes/active-directory/AD_LDAP_USER_DN
