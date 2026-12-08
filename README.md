# Calculadora de metros cúbicos para madera

Cubicadora de palos y rumas. App Android para calcular cuánta madera se está comprando y cuánto cuesta, pensada para quien compra palos o rumas en terreno, donde muchas veces no hay señal.

## Para qué se hizo

Al comprar madera en bruto para aserrar hay que cubicar cada palo y sumar toda la carga (por ejemplo, una camionada) para saber cuánto se paga. Hacerlo a mano o con la calculadora del teléfono es lento y se presta para errores. Esta app lo hace en el momento: se ingresan las medidas, se van agregando los palos y al final entrega el total de madera y el total a pagar.

Se hizo como APK para que funcione **sin internet** y se abra con un toque desde la pantalla de inicio, sin cuentas ni configuraciones, para que la pueda usar cualquier persona aunque no se maneje mucho con la tecnología.

## Qué calcula

**Metros cúbicos (por palo)**
- Se ingresa el diámetro menor en centímetros y el largo en metros.
- Fórmula de aserradero: diámetro menor² × largo ÷ 10.000.
- Ejemplo: un palo de 20 cm × 3,20 m da 0,128 m³.

**Metros ruma**
- Se ingresa la altura y el ancho de la ruma en metros. El largo es fijo de 2,44 m, que es como se venden los palos en Chile.
- 1 metro ruma = 1 m de alto × 1 m de ancho × 2,44 m de largo.
- Además muestra la equivalencia aproximada en metros estéreos y en metros cúbicos de madera (entre 1,5 y 1,6 m³ por metro ruma).

En los dos modos:
- Botón para agregar cada palo o ruma, con la lista y el volumen de cada uno.
- Precio por unidad (por m³ o por metro ruma) para calcular el total a pagar.
- Los datos quedan guardados en el teléfono aunque se cierre la app.

## Instalación

1. Descargar `Cubicadora-de-Palos.apk` en el teléfono Android.
2. Abrir el archivo y permitir la instalación de apps de origen desconocido.
3. Si aparece un aviso de Play Protect, elegir "Instalar de todas formas" (sale porque la app no viene de Google Play).

Requisitos: Android 5.0 o superior. Pesa unos 75 KB y no pide ningún permiso.

## Código fuente

El proyecto completo de la app está en la carpeta [`android/`](android/), a la vista en esta misma página. También está todo junto en `codigo-fuente.zip` para descargarlo de una vez.

- `android/assets/index.html`: la calculadora completa (HTML, CSS y JavaScript en un solo archivo). Ahí están las fórmulas y la interfaz.
- `android/src/.../MainActivity.java`: abre la calculadora dentro de la app, sin conexión.
- `android/res/`: ícono y colores de la app.
- `android/AndroidManifest.xml`: nombre de la app y versión mínima de Android.
- `android/build.sh`: script para compilar y firmar la APK.

Para compilarla en Ubuntu se necesitan los paquetes `aapt apksigner zipalign dalvik-exchange libandroid-23-java`, y luego:

```sh
cd android
keytool -genkeypair -keystore cubicadora.jks -alias cubicadora -keyalg RSA -validity 10000
./build.sh
```

La llave de firma original no está en el repositorio. Si compilas con una llave propia, tu APK no se podrá instalar encima de la publicada aquí: hay que desinstalar la anterior primero.
