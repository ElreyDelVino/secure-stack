# Secure Stack
Infraestructura web para una startup: Apache con dos Virtual Hosts aislados,
HTTPS con redireccion automatica, SFTP y FTPS seguro, cuotas de disco y cortafuegos.
Servidor: Ubuntu Server 24.04 LTS.

## Dominios

|Dominio        | Carpeta                 | Desarrollador |
|---------------|-------------------------|---------------|
|`sitio-a.test` | `/var/www/sitio-a/html` | `dev-a`       |
| `sitio-b.test`| `/var/www/sitio-b/html` | `dev-b`       |