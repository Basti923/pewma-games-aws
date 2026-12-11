# Pewma Games — Infraestructura Web en AWS

Despliegue en alta disponibilidad para la plataforma web de **Pewma Games** en la región **US East (N. Virginia) `us-east-1`**.

## Arquitectura Implementada
![Diagrama de Arquitectura](./Diagrama.drawio.png)

### Servicios principales
* **Red (`pewma-bz-vpc`):** Dos Zonas de Disponibilidad (`us-east-1a` y `us-east-1b`) con subredes públicas y privadas e Internet Gateway (`pewma-bz-igw`).
* **Balanceo y Cómputo:** Application Load Balancer (`pewma-bz-alb`) + Auto Scaling Group (`pewma-bz-asg`, mín. 2 / máx. 4 instancias `t3.micro`) con plantilla `pewma-bz-lt`.
* **Base de Datos:** Amazon RDS for PostgreSQL (`pewma-bz-db`) en configuración **Multi-AZ** dentro de subredes privadas.
* **Almacenamiento y Seguridad:** Bucket S3 privado (`pewma-bz-arcade`), AWS Secrets Manager para credenciales de base de datos, IAM Role (`pewma-bz-ec2-role`) y Security Groups encadenados.

## Estimación de Costos
* **Costo mensual estimado:** $113,45 USD (optimizable a $81,49 USD/mes con Reserved Instances, Savings Plans y Graviton).
* **Enlace Calculadora AWS:** https://calculator.aws/#/estimate?id=808a016cef07d94b5b717954786146846ed29680
* **Respaldo PDF:** [Ver estimación en PDF](<./Calculadora de precios de AWS - Bastián Zúñiga.pdf>)

## Contenido del Repositorio
* `Diagrama.drawio.png`: Diagrama de red, seguridad y propuesta de CDN con CloudFront.
* `user-data.sh`: Script de aprovisionamiento automático de instancias EC2.
* `Calculadora de precios de AWS - Bastián Zúñiga.pdf`: Detalle exportado desde AWS Pricing Calculator.
