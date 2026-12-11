# Pestaña YouTube → vMix por SRT

El panel toma un link de YouTube (video o vivo) y lo manda a vMix por SRT,
sin usar el input de YouTube de vMix.

## Una sola vez

1. Ejecutar `INSTALAR-YT-DLP.cmd`: baja `tools\yt-dlp.exe`.
2. En vMix: **Add Input > Stream / SRT**, tipo **SRT**, modo **Listener**,
   puerto **9100**, latencia **300 ms**. Anotar el número de ese input.
3. Reiniciar el panel.

## Uso

- Pestaña **YouTube**: pegar el link y apretar **Mandar a vMix**.
- Poner el número del input SRT (queda guardado) y usar **A Preview** o **Al aire**.
- **Cambiar video**: pegar otro link y volver a apretar. **Parar** corta el envío.

## Ajustes (variables de entorno, opcionales)

| Variable | Por defecto |
|---|---|
| `YT_SRT_HOST` | igual a `VMIX_HOST` |
| `YT_SRT_PORT` | 9100 |
| `YT_SRT_LATENCY_MS` | 300 |
| `YT_FPS` | 30 |
| `YT_VIDEO_BITRATE` | 6000k |
| `YT_MAX_HEIGHT` | 1080 |

Si YouTube deja de andar ("Sign in", "403", "no formats"): volver a ejecutar
`INSTALAR-YT-DLP.cmd` para actualizar yt-dlp.
