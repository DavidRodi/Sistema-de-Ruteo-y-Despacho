# Mapa de acciones autorizables

Fuente: catálogo central; acciones asignables sólo dentro de Permisos.
Ver una pantalla no concede editarla ni exportarla. Exportar exige también verla.

## Reglas compuestas
- Dividir/reacomodar/transferir: Ver Ruteo más la acción correspondiente.
- Asignar unidades: Ver Ruteo + editar línea, caja, placa caja y tractor.
- Visibilidad: Ver Ruteo + cargar + editar CERT.
- PDF/IPMAIL: Ver Despacho + cargar + editar cada campo aplicado.
- Catálogo operadores: catálogo + editar licencia; desde Despacho, también verlo.
- Notas: Ver Ruteo + crear.nota o eliminar.nota.
- TARIMAS ruta: autoridad compatible editar.parada.tarimas.
- Superadmin: autoridad administrativa protegida, no asignable a permisos.

## Límites actuales
Cargar y catálogo aún reúnen operaciones relacionadas; transferencia completa y parcial comparten acción.
Los permisos restringen acciones y pantallas, no filas por ruta/fecha ni columnas individuales de lectura.

## Ruteo

| Acción | Qué autoriza |
|---|---|
| `ver.ruteo` | Ver Ruteo |
| `crear.ruta` | Agregar rutas |
| `crear.parada` | Agregar tiendas |
| `eliminar.parada` | Quitar tiendas |
| `dividir.ruta` | Dividir rutas y redistribuir sus tiendas |
| `reacomodar.paradas` | Reacomodar tiendas dentro de una ruta |
| `transferir.paradas` | Transferencia de tiendas entre rutas |
| `editar.ruta.desco` | DESCO DE RUTA (desco) |
| `editar.ruta.cortina` | CORTINA (cortina) |
| `editar.ruta.cert` | CERT (cert) |
| `editar.ruta.llega` | LLEGA (llega) |
| `editar.ruta.refri_conge` | CONGE/REFRI (refri_conge) |
| `editar.ruta.ruta` | RUTA (ruta) |
| `editar.ruta.caja` | CAJA (caja) |
| `editar.ruta.placa_caja` | PLACA R (placa_caja) |
| `editar.ruta.tractor` | TRACTOR (tractor) |
| `editar.ruta.placa_tractor` | PLACA (placa_tractor) |
| `editar.ruta.autorizacion` | AUTORIZACIÓN (autorizacion) |
| `editar.ruta.linea` | LÍNEA (linea) |
| `editar.ruta.cap` | CAP (cap) |
| `editar.ruta.tarimas_ruta` | TARIMAS (tarimas_ruta) |
| `editar.ruta.seteo` | TEMP (seteo) |
| `editar.ruta.optimo` | ÓPTIMO (optimo) |
| `editar.ruta.limite_ruteo` | LÍMITE (limite_ruteo) |
| `editar.ruta.salida` | SALIDA (salida) |
| `editar.ruta.factura` | FACTURA (factura) |
| `editar.ruta.solicitud` | SOLICITUD (solicitud) |
| `editar.ruta.formado` | FORMADO (formado) |
| `editar.ruta.enrampe` | ENRAMPE (enrampe) |
| `editar.ruta.te` | T.E. (te) |
| `editar.ruta.retiro` | RETIRO (retiro) |
| `editar.ruta.tr` | T.R. (tr) |
| `editar.ruta.caseta` | CASETA (caseta) |
| `editar.ruta.zona_01` | ZONA 01 (zona_01) |
| `editar.parada.desco` | DESCO |
| `editar.parada.det` | DETTE |
| `editar.parada.estado` | ESTADO |
| `editar.parada.formato` | FORMATO |
| `editar.parada.tienda` | TIENDA |
| `editar.parada.cajas` | CAJAS |
| `editar.parada.tarimas` | TARIMAS |
| `editar.parada.ventana` | VENTANA |
| `editar.parada.lt` | LT |

## Status ruta

| Acción | Qué autoriza |
|---|---|
| `ver.estatus` | Ver Status ruta |
| `editar.ruta.wave` | WAVE (wave) |
| `editar.ruta.entrega` | ENTREGA (entrega) |
| `editar.ruta.cp` | CP (cp) |
| `editar.ruta.real_ts` | REAL (real_ts) |
| `editar.ruta.tif` | TIF (tif) |
| `editar.ruta.fito` | FITO/DIC (fito) |
| `editar.ruta.tipo_viaje` | TIPO VIAJE (tipo_viaje) |
| `editar.ruta.status_ruta` | STATUS RUTA (status_ruta) |
| `editar.ruta.estatus` | ESTATUS (estatus) |
| `editar.ruta.h_desp` | H. DESP (h_desp) |
| `editar.ruta.status_doc` | STATUS DOC (status_doc) |
| `editar.ruta.id_master` | ID MASTER (id_master) |
| `editar.ruta.monto_pref` | MONTO/PREF (monto_pref) |
| `editar.ruta.id_retorno` | ID RETORNO (id_retorno) |
| `editar.ruta.status_wtms` | STATUS WTMS (status_wtms) |
| `editar.ruta.status_ruta2` | STATUS RUTA (status_ruta2) |
| `editar.ruta.ccp` | CCP (ccp) |
| `editar.ruta.panico` | PÁNICO (panico) |
| `editar.ruta.salida_ts` | SALIDA (salida_ts) |
| `editar.ruta.temperatura` | TEMPERATURA (temperatura) |
| `editar.ruta.usuario_wtms` | USUARIO WTMS (usuario_wtms) |

## Base de despacho

| Acción | Qué autoriza |
|---|---|
| `ver.despacho` | Ver Base de despacho |
| `editar.ruta.carta_porte` | CARTA PORTE |
| `editar.ruta.costos_ida` | COSTOS IDA |
| `editar.ruta.status_ida` | STATUS IDA |
| `editar.ruta.costo_retorno` | COSTO RETORNO |
| `editar.ruta.status_retorno` | STATUS RETORNO |
| `editar.ruta.licencia` | LIC. |
| `editar.ruta.operador` | OPERADOR |
| `editar.ruta.temp_enrampe` | TEMP. ENRAMPE |
| `editar.ruta.temp_desenrampe` | TEMP. DESENRAMPE |
| `editar.ruta.hora_facturacion` | HORA DE FACTURACION |
| `editar.parada.factura_despacho` | FAC. |
| `editar.parada.monto_factura` | MONTO FACTURA |
| `editar.parada.gls_emb` | GLS DE EMB. |
| `editar.parada.captura` | CAPTURA |
| `editar.parada.marchamo_1` | MARCHAMO 1 |
| `editar.parada.marchamo_2` | MARCHAMO 2 |
| `editar.parada.marchamo_3` | MARCHAMO 3 |
| `editar.parada.marchamo_4` | MARCHAMO 4 |
| `editar.parada.marchamo_5` | MARCHAMO 5 |
| `editar.parada.cita` | CITA |

## Catálogos

| Acción | Qué autoriza |
|---|---|
| `catalogo` | Actualizar catálogos (unidades, operadores y Ventana de recibo) |

## Dashboard y funciones compartidas

| Acción | Qué autoriza |
|---|---|
| `ver.dashboard` | Consultar Dashboard operativo |
| `exportar.ruteo` | Exportar Excel de Ruteo |
| `exportar.estatus` | Exportar Excel de Status ruta |
| `exportar.despacho` | Exportar Excel de Base de despacho |
| `crear.nota` | Agregar notas a una ruta |
| `eliminar.nota` | Eliminar notas de una ruta |
| `cargar` | Crear ruteo desde Dispatch |
| `bitacora` | Consultar historial de rutas |
