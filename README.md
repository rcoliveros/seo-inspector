SEO Inspector en PowerShell

Este repositorio contiene un script en PowerShell para realizar un análisis SEO técnico básico de sitios web, extrayendo información clave para evaluar su optimización y estructura.

---

## Script incluido

### seo_inspector.ps1

- Solicita la URL del sitio web a analizar.  
- Valida la URL ingresada.  
- Extrae y muestra:  
  - Título de la página.  
  - Meta descripción completa (contenido).  
  - Etiqueta H1 principal.  
  - Lista de enlaces detectados (href).  
  - Recursos externos (scripts, hojas de estilo, imágenes).  
  - Peso estimado del HTML en KB.  
- Presenta los resultados de forma clara y con colores en consola para mejor lectura.  

Ideal para análisis rápidos de SEO técnico desde la consola, sin depender de navegadores o herramientas externas.

---

## Cómo usar

1. Abre PowerShell.  
2. Navega a la carpeta donde está el script seo_inspector.ps1.  
3. Ejecuta: .\seo_inspector.ps1
4. Ingresa la URL completa del sitio web cuando se te solicite (ej. https://tusitio.com).  
5. Revisa el informe que se muestra en consola.

---

## Requisitos

- Windows PowerShell 5.1 o superior.  
- Conexión a Internet para acceder al sitio web analizado.  
- Política de ejecución de scripts habilitada o con permiso temporal: Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

---

## Autor

Ramón Oliveros  
https://rcoliveros.dev

---

Si tienes dudas o sugerencias, no dudes en abrir un issue o contactarme.

