-- 19: artículos de las lecciones de los cursos 5 a 11 (video y lectura; los quiz no llevan).
-- El texto va en educacion.contenido.descripcion, enlazado desde educacion.leccion.id_contenido.
-- Idempotente y sin borrados: si la lección ya tiene contenido se actualiza su texto; si no, se crea y se enlaza.
-- Contenido educativo general (muestra SENA); las cifras son ejemplos ilustrativos, no tasas oficiales.

CREATE TEMP TABLE _art (slug VARCHAR(100) PRIMARY KEY, texto TEXT NOT NULL);

INSERT INTO _art (slug, texto) VALUES
('presupuesto-50-30-20-l1', $t$La regla 50/30/20 divide tu ingreso mensual neto (lo que realmente te llega a la cuenta) en tres bolsillos: 50 % para necesidades, 30 % para gustos y 20 % para ahorro o pago de deudas.

Funciona mejor que anotar cada gasto porque solo exige tres decisiones al mes en lugar de cientos. Si ganas 2.000.000, la regla te propone 1.000.000 para lo indispensable, 600.000 para gustos y 400.000 para tu futuro.

No es una ley: es un punto de partida. Si pagas un arriendo alto, quizá tus necesidades sean el 60 %; lo importante es que el ahorro salga primero y no sea lo que sobra al final.$t$),
('presupuesto-50-30-20-l2', $t$Para repartir tus gastos necesitas saber en qué bolsillo cae cada uno.

Necesidades: arriendo o cuota de vivienda, servicios públicos, mercado básico, transporte al trabajo o estudio, salud y el pago mínimo de tus deudas.
Gustos: salidas, suscripciones de entretenimiento, ropa que no reemplaza algo indispensable, domicilios y viajes.
Ahorro: fondo de emergencia, metas (un viaje, un computador) y pagos extra a deudas.

Los casos grises se deciden con una pregunta: ¿qué pasa si dejo de pagarlo un mes? Si te quedas sin techo, comida o trabajo, es necesidad. El plan de datos del celular suele ser necesidad; el plan con 10 plataformas de streaming, gusto.

Haz el ejercicio con tu último extracto y verás cuál bolsillo se está comiendo a los otros.$t$),
('presupuesto-50-30-20-l3', $t$Tres errores rompen casi todos los presupuestos.

1. Presupuestar sobre el ingreso bruto. Si tu sueldo bruto es 3.000.000 pero te llegan 2.700.000 después de descuentos, tu presupuesto debe partir de 2.700.000. Lo que no llega a tu cuenta no se puede gastar.

2. Olvidar los gastos anuales. El seguro del vehículo, la matrícula, los regalos de diciembre y el impuesto predial no se pagan cada mes, pero llegan. Suma lo que gastas al año en ellos y divídelo en 12: guarda esa cuota mensual en tu bolsillo de ahorro.

3. No dejar colchón. Cada mes tiene imprevistos. Reserva entre el 5 % y el 10 % del ingreso como margen, para que un gasto inesperado no te obligue a usar la tarjeta.

Revisa tu presupuesto una vez al mes y ajústalo; un presupuesto que no se corrige se abandona.$t$),
('presupuesto-50-30-20-l4', $t$Armemos un presupuesto con un ingreso neto de 2.800.000 al mes.

Necesidades (50 %): 1.400.000. Por ejemplo, arriendo 900.000, servicios 180.000, mercado 250.000 y transporte 70.000.
Gustos (30 %): 840.000 para salidas, suscripciones y compras personales.
Ahorro y deudas (20 %): 560.000. Una parte para un fondo de emergencia (meta: tres meses de gastos necesarios) y otra para tu primera meta.

Pasos para hacer el tuyo: 1) escribe tu ingreso neto; 2) multiplica por 0,5, 0,3 y 0,2 para ver tus topes; 3) lista tus gastos reales del último mes y ubícalos en su bolsillo; 4) compara y ajusta el que se pasó; 5) programa el ahorro para que se transfiera el día que cobras.

Si tus necesidades superan el 50 %, no te desanimes: ajusta los porcentajes (por ejemplo 60/20/20) y fija una fecha para volver al reparto original.$t$),
('tarjetas-responsable-l1', $t$Una tarjeta de crédito es un préstamo rotativo: el banco te presta hasta un cupo y tú decides cuánto usar y cómo pagar.

Tres fechas mandan: la fecha de corte (el día en que se cierra el extracto y se suman tus compras), la fecha límite de pago (el último día para pagar sin caer en mora) y el día en que se causan los intereses sobre el saldo que quede sin pagar.

Si compras el día siguiente al corte, tendrás más días hasta tu fecha límite de pago. Si pagas el valor total del extracto antes del límite, normalmente no pagas intereses de compras de contado.

Lee tu extracto: verás el cupo total, el cupo disponible, el pago mínimo, el pago total y la tasa efectiva anual aplicada. Entender esas seis casillas evita la mayoría de los sustos.$t$),
('tarjetas-responsable-l2', $t$El pago mínimo parece amable, pero es la forma más cara de usar la tarjeta.

Ejemplo ilustrativo: una deuda de 1.200.000 con una tasa de 2,5 % mensual. Solo en intereses, el primer mes se generan unos 30.000. Si pagas solo el mínimo, una parte de tu cuota se va en intereses y apenas una porción reduce el capital.

Después de un año de pagar solo el mínimo, lo común es que sigas debiendo más de la mitad del valor inicial y hayas pagado cientos de miles de pesos solo en intereses.

Regla práctica: paga siempre el total del extracto. Si no puedes, paga lo más alto posible por encima del mínimo y no uses la tarjeta para nuevas compras mientras tengas saldo. Los intereses se calculan sobre el saldo, así que cada peso que abonas hoy te ahorra intereses mañana.$t$),
('tarjetas-responsable-l3', $t$Diferir una compra a cuotas la divide en pagos mensuales, y cada cuota lleva intereses.

Conviene diferir cuando: la compra es necesaria y no tienes el efectivo completo; la tasa es baja o la entidad ofrece cuotas sin interés; y puedes pagar las cuotas sin sacrificar tu ahorro.

Es mejor pagar de contado cuando: la tasa de la tarjeta es alta; la compra es un gusto; o ya tienes otras cuotas activas.

Antes de diferir, pregunta tres cosas: ¿cuál es la tasa mensual?, ¿cuánto pagaré en total al final? y ¿cuántas cuotas tengo ya? Si la suma de tus cuotas supera el 30 % de tu ingreso, estás comprometiendo demasiado tu futuro.

Puedes elegir el número de cuotas al momento de la compra o llamando al banco; a más cuotas, menor pago mensual pero mayor costo total.$t$),
('tarjetas-responsable-l4', $t$Cuatro comportamientos suelen anteceder al sobreendeudamiento.

1. Pagar solo el mínimo varios meses seguidos.
2. Usar el cupo casi completo (más del 70 %) de manera constante.
3. Pagar una tarjeta con otra, o con avances en efectivo, que son los más caros.
4. Dejar de mirar el extracto: no saber cuánto debes ni cuándo vence.

Si reconoces una o más señales, actúa pronto: congela el uso de la tarjeta, haz una lista de tus deudas con su saldo y tasa, y paga primero la más cara. Llama a la entidad para preguntar por una reestructuración antes de entrar en mora, porque es más fácil negociar a tiempo.

La tarjeta es una herramienta: te gana cuando la usas sin plan y trabaja para ti cuando pagas el total, aprovechas sus beneficios y la mantienes por debajo del 30 % del cupo.$t$),
('historial-desde-cero-l1', $t$Tu puntaje de crédito es un número que resume qué tan bien has manejado tus deudas. Lo calculan las centrales de riesgo, empresas como Datacrédito (Experian) y TransUnion, a partir de la información que bancos, cooperativas y empresas de servicios reportan sobre ti.

Ellas no deciden si te prestan: solo entregan el reporte y un puntaje. Cada entidad, según su política, aprueba o rechaza.

Los datos que se reportan incluyen: qué obligaciones tienes, cuánto debes, si pagas a tiempo y si has estado en mora. Si nunca has tenido crédito, tu historial está vacío: no es malo, pero la entidad no tiene información para evaluarte.

Tienes derecho a consultar tu reporte y a pedir corrección si hay errores. Revísalo al menos una vez al año.$t$),
('historial-desde-cero-l2', $t$Cinco factores mueven tu puntaje.

1. Historial de pago: pagar a tiempo es lo que más pesa. Un solo atraso reciente puede bajarlo bastante.
2. Uso del cupo: usar mucho de tu cupo total (por ejemplo más del 70 %) se ve como riesgo. Lo ideal es mantenerte por debajo del 30 %.
3. Antigüedad: un historial largo y sano ayuda; por eso conviene no cerrar sin necesidad tu producto más antiguo.
4. Mezcla de productos: manejar bien distintos tipos de crédito (tarjeta, libranza, vehículo) muestra experiencia.
5. Consultas nuevas: pedir muchos créditos en poco tiempo puede interpretarse como urgencia de dinero.

Cada central pondera estos factores a su manera, así que el número puede diferir entre una y otra. Lo importante son los hábitos que están detrás.$t$),
('historial-desde-cero-l3', $t$Algunos mitos sobre el crédito te pueden hacer tomar malas decisiones.

Mito: consultar tu propio puntaje lo baja. Falso: consultar tu reporte personal no lo afecta.
Mito: cerrar tarjetas siempre ayuda. No siempre: al cerrar una, reduces tu cupo total y, si tenías deuda en otra, tu porcentaje de uso sube. Además pierdes antigüedad.
Mito: estar en la lista negra para siempre. Los reportes negativos tienen un tiempo máximo de permanencia definido por la ley, y se actualizan al ponerte al día.
Mito: sin deudas tengo mejor puntaje. No necesariamente: sin historial la entidad no sabe cómo pagas.
Mito: pagar una deuda reportada borra el reporte en seguida. Se actualiza el estado, pero el dato histórico permanece un tiempo.

Antes de creer una regla, contrástala con tu propio reporte.$t$),
('historial-desde-cero-l4', $t$Un plan de seis meses para mejorar tu historial, aunque vengas de un reporte negativo.

Mes 1: pide tu reporte, revisa errores y haz una lista de todas tus deudas con su saldo.
Mes 2: ponte al día con las que están en mora, empezando por las más pequeñas; pide acuerdos de pago por escrito.
Mes 3: programa el pago automático del mínimo en todas las obligaciones para no atrasarte nunca más.
Mes 4: baja el uso de tus tarjetas por debajo del 30 % del cupo.
Mes 5: evita pedir créditos nuevos; cada solicitud genera una consulta.
Mes 6: vuelve a consultar tu reporte y compara. Si todo va bien, considera un producto pequeño (como una tarjeta con cupo bajo) y págalo completo cada mes.

Cuando saldas una deuda reportada, pide el paz y salvo y verifica que la entidad actualice el reporte.$t$),
('salir-de-deudas-l1', $t$Lo primero para salir de deudas es saber cuánto debes de verdad. Haz un inventario en una tabla con cuatro columnas: entidad, saldo actual, tasa de interés mensual o anual, y cuota mensual.

Reúne tus extractos y suma todo; muchas personas se sorprenden con el total porque nunca lo han visto junto. Incluye también deudas informales (familiares, amigos, fiado) aunque no tengan interés.

Con la tabla responde tres preguntas: ¿cuánto pago al mes en total?, ¿qué porcentaje de mi ingreso es?, y ¿cuál tiene la tasa más alta? Si tus cuotas superan el 40 % de tu ingreso, estás en zona de riesgo y necesitas un plan.

Guarda la tabla y actualízala cada mes: ver el saldo bajar es la mejor motivación.$t$),
('salir-de-deudas-l2', $t$Existen dos métodos populares para pagar deudas.

Bola de nieve: pagas el mínimo en todas y destinas todo lo extra a la deuda de menor saldo. Cuando la saldas, usas su cuota para la siguiente. Ventaja: logros rápidos que te motivan. Desventaja: puede costar más intereses.

Avalancha: destinas el extra a la deuda con la tasa más alta, sin importar el saldo. Ventaja: es matemáticamente la que menos intereses cobra. Desventaja: el primer logro puede tardar.

¿Cuál elegir? Si necesitas motivación visible, bola de nieve; si te mueven los números y tienes disciplina, avalancha. También puedes mezclar: empieza por una deuda pequeña para ganar impulso y luego sigue por la más cara.

Sea cual sea, el truco es el mismo: no dejes de pagar el mínimo de las demás y no adquieras deudas nuevas mientras avanzas.$t$),
('salir-de-deudas-l3', $t$Si no puedes cumplir una cuota, habla con la entidad antes de caer en mora.

Qué pedir: reducción de la cuota ampliando el plazo, reestructuración de la deuda, un periodo de gracia, o una tasa menor. Pregunta también si hay descuentos por pago total de contado.

Con quién hablar: usa los canales oficiales (línea de atención, oficina o la sección de cobranza) y, si no te resuelven, el defensor del consumidor financiero de la entidad.

Qué dejar por escrito: todo acuerdo debe constar en un documento con el nuevo valor, las fechas de pago y la confirmación de que no habrá cobros adicionales. Guarda comprobantes de cada pago.

Prepárate antes de llamar: lleva tu presupuesto y propón una cuota que sí puedas pagar; una propuesta realista tiene más posibilidades de ser aceptada.$t$),
('intro-bolsa-l1', $t$Una bolsa de valores es un mercado organizado donde se compran y venden títulos, como acciones y bonos, de manera transparente y regulada.

Los participantes son: los emisores, empresas o gobiernos que necesitan dinero y emiten títulos; los inversionistas, que compran esos títulos buscando rentabilidad; y las comisionistas de bolsa, firmas autorizadas que ejecutan las órdenes de compra y venta por ti.

La bolsa sirve para que las empresas se financien sin depender solo de bancos y para que tú puedas ser socio de compañías o prestarles dinero a cambio de intereses.

Invertir no es apostar: es poner tu dinero a trabajar entendiendo qué compras, cuánto riesgo asumes y por cuánto tiempo. Ningún título tiene rentabilidad garantizada, y puedes perder parte de lo invertido.$t$),
('intro-bolsa-l2', $t$Tres instrumentos básicos, tres perfiles de riesgo.

Acciones: son pequeñas partes de una empresa. Si le va bien, su precio sube y puede pagar dividendos; si le va mal, baja. Riesgo alto, horizonte largo (años).

Bonos: son préstamos que le haces a una empresa o al gobierno. Te pagan intereses en fechas pactadas y te devuelven el capital al vencimiento. Riesgo menor que las acciones, aunque depende de quién emite.

Fondos de inversión: reúnen el dinero de muchas personas y un administrador lo invierte en varios activos. Permiten diversificar con montos pequeños. El riesgo depende de lo que contenga el fondo.

Antes de elegir, define tu objetivo y cuándo necesitas el dinero: para metas a menos de tres años conviene menos riesgo; para metas a diez años o más puedes tolerar más variaciones.$t$),
('intro-bolsa-l3', $t$Para empezar a invertir necesitas abrir una cuenta con una comisionista de bolsa o una fiduciaria autorizada por la Superintendencia Financiera.

Documentos habituales: copia de la cédula, soportes de ingresos y de origen de fondos, información de contacto y diligenciar un formulario de perfil de riesgo.

Antes de abrir compara: el monto mínimo de entrada (algunas plataformas piden montos bajos y otras más altos), las comisiones por comprar y vender, los costos de administración y las herramientas que ofrecen para aprender.

Verifica siempre que la entidad esté vigilada: consulta su registro en la Superintendencia Financiera. Desconfía de quien te prometa rentabilidades fijas altas o te pida transferir a cuentas personales.

Empieza con un monto que no necesites a corto plazo y aprende con poco antes de aumentar.$t$),
('intro-criptomonedas-l1', $t$Una criptomoneda es un activo digital que funciona sobre una red de computadores, sin banco central que la emita. Bitcoin, creada en 2009, fue la primera.

Quién las emite: no hay un emisor único; las reglas están en un programa abierto y la red de participantes valida las transacciones. Qué las respalda: ningún activo físico ni gobierno; su valor depende de la confianza y de la oferta y demanda.

Por eso su precio puede subir o bajar con mucha fuerza en pocos días. Algunas personas las usan como reserva de valor, otras para enviar dinero, y muchas simplemente especulan.

Antes de poner dinero, entiende que: no hay seguro de depósitos, si pierdes tus claves no hay quien las recupere y las regulaciones siguen cambiando. Invierte solo lo que puedas perder.$t$),
('intro-criptomonedas-l2', $t$Imagina el libro de cuentas de una tienda de barrio. En el modelo tradicional, un solo tendero lo guarda y puede borrar o alterar una página.

Ahora imagina que cada cliente tiene una copia idéntica del libro. Cada vez que se anota una venta, todos actualizan su copia y la anotación queda enlazada con la anterior. Para alterar una venta antigua habría que cambiar las copias de la mayoría al mismo tiempo, algo casi imposible.

Eso es una blockchain: una cadena de bloques (páginas) enlazados, copiada en muchos computadores. Los participantes que validan los bloques reciben una recompensa.

Qué aporta: transparencia y resistencia a la manipulación. Qué no resuelve: no vuelve segura una inversión ni protege de estafas; la tecnología puede ser sólida y el negocio construido sobre ella, fraudulento.$t$),
('intro-criptomonedas-l3', $t$Las estafas con cripto comparten banderas rojas.

1. Rendimientos garantizados: ninguna inversión legítima asegura ganancias; si prometen 5 % semanal, desconfía.
2. Referidos obligatorios: si tu ganancia depende de traer más personas, es un esquema piramidal.
3. Presión de tiempo: «solo hoy», «últimos cupos».
4. Gente famosa «recomendando» en redes: suelen ser anuncios falsos.
5. Plataformas sin registro ni datos claros de quién las respalda, o que no te dejan retirar.
6. Piden tus claves privadas o frases semilla: nadie legítimo las necesita.

Cómo protegerte: investiga quién está detrás, empieza con montos pequeños, usa plataformas conocidas, activa la verificación en dos pasos y guarda tus claves sin compartirlas. Si te estafaron, guarda las pruebas y denuncia ante la Fiscalía y la Superintendencia correspondiente.$t$),
('gestion-portafolio-l1', $t$Un portafolio es el conjunto de inversiones que tienes. Los pesos objetivo definen qué porcentaje va a cada tipo de activo.

La regla es simple: cuanto más lejos está tu meta, más riesgo puedes tolerar, porque tienes tiempo para recuperarte de las caídas.

Ejemplos ilustrativos: meta a 3 años, mezcla conservadora (por ejemplo, 80 % renta fija y 20 % renta variable); meta a 10 años, mezcla moderada (50 % y 50 %); meta a 25 años, mezcla de crecimiento (por ejemplo, 80 % renta variable y 20 % renta fija).

No existe un porcentaje perfecto: depende de tu tolerancia al riesgo, de tus ingresos y de tu fondo de emergencia. Escribe tus pesos objetivo y el motivo; así, cuando el mercado se mueva, decidirás con un plan y no por miedo.$t$),
('gestion-portafolio-l2', $t$Con el tiempo, los activos que suben pesan más y tu mezcla se aleja del objetivo. Rebalancear es volver a los pesos originales.

Por calendario: revisas cada seis o doce meses, siempre en la misma fecha, y ajustas. Es simple y evita decidir por emoción.

Por desviación: fijas un límite (por ejemplo, 5 puntos porcentuales) y ajustas solo cuando algún activo se pasa de su peso objetivo.

Cómo hacerlo: vende un poco de lo que creció y compra lo que quedó por debajo; o, más barato, dirige tus nuevos aportes a lo que está por debajo del objetivo. Ten presente las comisiones y los impuestos de cada movimiento.

Lo importante es elegir una disciplina y cumplirla; improvisar suele llevar a comprar caro y vender barato.$t$),
('gestion-portafolio-l3', $t$Tres métricas bastan para hacer seguimiento.

Rentabilidad real: lo que ganaste descontando la inflación y los costos. Si tu portafolio rindió 9 % y la inflación fue 6 %, tu rentabilidad real fue cercana al 3 %.

Volatilidad: qué tanto sube y baja el valor. A mayor volatilidad, más incómodo y riesgoso el recorrido; sirve para comprobar que tu portafolio se parezca al riesgo que dijiste tolerar.

Máxima caída: el mayor descenso desde un punto alto hasta uno bajo. Pregúntate si habrías podido aguantar esa caída sin vender.

Revisa estas tres cifras cada trimestre y compáralas con tu objetivo. Si algo cambió mucho, no reacciones en el acto: revisa tu plan, tus pesos y tu horizonte antes de actuar.$t$);

-- 1) Lecciones que ya tienen contenido: se actualiza el texto
UPDATE educacion.contenido c
   SET descripcion = a.texto
  FROM educacion.leccion l
  JOIN _art a ON a.slug = l.slug
 WHERE l.id_contenido = c.id_contenido;

-- 2) Lecciones sin contenido: se crea y se enlaza
DO $$
DECLARE
  r RECORD;
  v INT;
BEGIN
  FOR r IN
    SELECT l.id_leccion, l.titulo, l.duracion_minutos, a.texto
      FROM educacion.leccion l
      JOIN _art a ON a.slug = l.slug
     WHERE l.id_contenido IS NULL
  LOOP
    INSERT INTO educacion.contenido (titulo, descripcion, duracion_minutos, activo)
    VALUES (r.titulo, r.texto, r.duracion_minutos, true)
    RETURNING id_contenido INTO v;

    UPDATE educacion.leccion SET id_contenido = v WHERE id_leccion = r.id_leccion;
  END LOOP;
END $$;

DROP TABLE _art;
