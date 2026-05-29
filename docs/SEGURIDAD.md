# Seguridad POS — checklist

1. Secretos en `.env`, repo privado, `.gitignore`
2. Contraseñas con hash fuerte; roles en servidor
3. Validar precios/cantidades en API
4. HTTPS en producción; logs de anulaciones, descuentos, cierre de caja

## Repo

- [ ] Privado
- [ ] Sin `.env` ni `*.sql` en Git
- [ ] Rotar credenciales expuestas antes

## Auth

- [ ] bcrypt / Argon2 / Identity
- [ ] Roles: mesero, cajero, cocina, admin

## Auditoría

- [ ] Log de acciones sensibles con usuario y fecha

```bash
./scripts/security-scan.sh
```

Ver [SECURITY_AUDIT.md](../SECURITY_AUDIT.md).
