<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=260&section=header&text=Asistente%20de%20estudio&desc=Bienvenidos%20usuarios%20a%20mi%20proyecto&fontSize=43&fontColor=ffffff&descSize=18&fontAlignY=38&descAlignY=58&animation=fadeIn"/>

<p align="justify">Este proyecto, llamado <b>asistente de estudio</b>, fue desarrollado en <b>pseint</b> como un ejercicio práctico para fortalecer la lógica de programación mediante la creación de un sistema de gestión de sesiones de estudio desde la consola. El programa cuenta con un menú principal de ocho opciones que permite <b>registrar, editar, eliminar, buscar, listar y consultar los detalles</b> de las sesiones de estudio, además de mostrar estadísticas generales sobre el progreso académico. Cada sesión almacena datos como el nombre del estudiante, la materia, el tema estudiado, la fecha, el tiempo dedicado al estudio, el estado y una observación, utilizando ocho arreglos con una capacidad de <b>100 posiciones cada uno</b>. Durante su desarrollo se aplicaron conceptos fundamentales de programación, como variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, además de procesos para buscar, modificar, eliminar y organizar registros. El proyecto también incorpora cálculos para obtener las horas totales de estudio y el promedio de horas por sesión. De esta manera, permite poner en práctica los conocimientos adquiridos en PSeInt y sirve como base para desarrollar sistemas de seguimiento académico más avanzados utilizando otros lenguajes y tecnologías.</p>

<h2 align="center">⚙️ Funcionamiento del menú principal</h2>

### ➕ Registrar sesión de estudio

<p align="justify">La opción <b>1) registrar sesión de estudio</b> permite almacenar una nueva sesión en el sistema. Al iniciar el registro, el programa asigna automáticamente un identificador utilizando la variable <b>siguienteID</b>, cuyo valor inicial es <b>1</b>. Después, incrementa esta variable para que la siguiente sesión reciba un nuevo identificador. A continuación, solicita el <b>nombre del estudiante, la materia, el tema estudiado, la fecha, el tiempo de estudio en horas, el estado y una observación</b>. Los datos se almacenan en la posición correspondiente de sus respectivos arreglos, utilizando <b>totalSesiones + 1</b> como índice. Finalmente, aumenta la variable <b>totalSesiones</b> en uno y muestra el mensaje <b>"sesion de estudio registrada correctamente."</b>. En el código actual, el registro no incluye una comprobación que impida superar las 100 posiciones disponibles en los arreglos.</p>

### ✏️ Editar sesión de estudio

<p align="justify">La opción <b>2) editar sesión de estudio</b> permite modificar la información de una sesión previamente registrada. Primero, el programa comprueba si la variable <b>totalSesiones</b> es igual a <b>0</b>. Si no existen registros, muestra el mensaje <b>"no hay sesiones registradas."</b>. En caso contrario, presenta una lista con el identificador, el estudiante, la materia, el tema, la fecha, el tiempo de estudio y el estado de cada sesión. Después, solicita el ID de la sesión que se desea editar e inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b>. Mediante un ciclo <b>para</b>, recorre los registros y compara sus identificadores con el valor introducido. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>Verdadero</b> y solicita los nuevos datos del estudiante, la materia, el tema, la fecha, el tiempo de estudio, el estado y la observación. Los valores se actualizan directamente en los arreglos correspondientes, mientras que el ID original se conserva. Finalmente, muestra el mensaje <b>"sesion editada correctamente."</b>. Si no encuentra una coincidencia, presenta el mensaje <b>"no se encontro una sesion con ese id."</b>.</p>

### 🗑️ Eliminar sesión de estudio

<p align="justify">La opción <b>3) eliminar sesión de estudio</b> permite eliminar una sesión mediante su identificador. Antes de comenzar, el programa comprueba si existen sesiones registradas. Si no hay registros, muestra el mensaje <b>"no hay sesiones registradas."</b>. Si existen sesiones, presenta una lista con el ID, el estudiante, la materia, el tema, la fecha, el tiempo de estudio y el estado de cada registro. Después, solicita el identificador de la sesión que se desea eliminar e inicializa la variable <b>encontrado</b> con el valor <b>Falso</b>. Un ciclo <b>para</b> recorre los registros hasta encontrar una coincidencia. Cuando la encuentra, el programa establece <b>encontrado</b> en <b>Verdadero</b> y comprueba si la sesión seleccionada se encuentra antes de la última posición ocupada. Si es así, utiliza un ciclo <b>para</b> controlado por la variable <b>j</b> para desplazar una posición hacia la izquierda los datos de los registros posteriores en los ocho arreglos: <b>id, estudiante, materia, tema, fecha, tiempoEstudio, estado y observacion</b>. Después, disminuye <b>totalSesiones</b> en uno y muestra el mensaje <b>"sesion eliminada correctamente."</b>. En el código actual, no se limpia explícitamente la última posición después del desplazamiento y el recorrido exterior continúa según los límites de su ciclo. Si el ID no se encuentra, muestra el mensaje <b>"no se encontro una sesion con ese id."</b>.</p>

### 🔎 Buscar sesión de estudio

<p align="justify">La opción <b>4) buscar sesión de estudio</b> permite localizar una sesión mediante su identificador. Primero, el programa comprueba si existen sesiones registradas. Si no hay registros, muestra el mensaje <b>"no hay sesiones registradas."</b>. En caso contrario, solicita el ID que se desea buscar e inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b>. A continuación, utiliza un ciclo <b>para</b> para recorrer los registros y comparar los identificadores almacenados con el valor introducido mediante la condición <b>id[i] = idBuscar</b>. Cuando encuentra una coincidencia, cambia la variable <b>encontrado</b> a <b>Verdadero</b> y muestra los datos de la sesión en una sola línea, incluyendo el ID, el estudiante, la materia, el tema, la fecha, el tiempo de estudio, el estado y la observación. Si finaliza el recorrido sin encontrar una coincidencia, presenta el mensaje <b>"no se encontro una sesion con ese id."</b>. Esta función facilita localizar una sesión concreta sin necesidad de consultar individualmente todos los registros.</p>

### 📋 Listar sesiones de estudio

<p align="justify">La opción <b>5) listar sesiones de estudio</b> permite visualizar todas las sesiones registradas en el sistema. Antes de mostrar la información, el programa comprueba si la variable <b>totalSesiones</b> es igual a <b>0</b>. Si no existen registros, presenta el mensaje <b>"no hay sesiones registradas."</b>. Si hay sesiones disponibles, utiliza un ciclo <b>para</b> para recorrer los arreglos desde la primera posición hasta el total de sesiones almacenadas. Durante el recorrido, muestra el identificador, el estudiante, la materia, el tema, la fecha, el tiempo de estudio, el estado y la observación de cada registro. Esta operación permite consultar la información de todas las sesiones de estudio sin tener que buscarlas una por una.</p>

### 📄 Ver detalles de la sesión

<p align="justify">La opción <b>6) ver detalles</b> permite consultar la información completa de una sesión específica mediante su identificador. Primero, el programa comprueba si existen sesiones registradas. Si no hay registros, muestra el mensaje <b>"no hay sesiones registradas."</b>. En caso contrario, solicita el ID de la sesión que se desea consultar e inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b>. Después, utiliza un ciclo <b>para</b> para recorrer los registros y comparar los identificadores. Cuando encuentra una coincidencia, establece la variable <b>encontrado</b> en <b>Verdadero</b> y presenta cada dato en una línea independiente: <b>ID, estudiante, materia, tema, fecha, tiempo de estudio, estado y observación</b>. El tiempo de estudio se muestra acompañado de la unidad <b>horas</b>. Si no encuentra el identificador solicitado, presenta el mensaje <b>"no se encontro una sesion con ese id."</b>. Esta opción facilita consultar de forma organizada todos los datos de una sesión individual.</p>

### 📊 Mostrar estadísticas

<p align="justify">La opción <b>7) mostrar estadísticas</b> permite obtener un resumen general de las sesiones de estudio registradas. Primero, el programa comprueba si existen sesiones almacenadas. Si la variable <b>totalSesiones</b> es igual a <b>0</b>, muestra el mensaje <b>"no hay sesiones registradas."</b>. En caso contrario, inicializa los contadores <b>totalPendientes, totalProceso y totalCompletadas</b> en cero, junto con el acumulador <b>totalHoras</b>. Después, utiliza un ciclo <b>para</b> para recorrer las sesiones y sumar los valores de <b>tiempoEstudio</b>, obteniendo así las horas totales dedicadas al estudio. Durante el mismo recorrido, comprueba el estado de cada sesión para contar las que se encuentran en <b>"pendiente"</b>, <b>"en proceso"</b> y <b>"completado"</b>. Una vez finalizado el recorrido, calcula el promedio de horas por sesión mediante la operación <b>totalHoras / totalSesiones</b>. Finalmente, muestra el total de sesiones, la cantidad de sesiones pendientes, las sesiones en proceso, las sesiones completadas, las horas totales de estudio y el promedio de horas por sesión. Los contadores de estado utilizan comparaciones exactas, por lo que únicamente contabilizan los registros cuyos valores coinciden con las cadenas indicadas en el código.</p>

### 🚪 Salir del menú principal

<p align="justify">La opción <b>8) salir</b> permite finalizar la ejecución del programa y muestra el mensaje <b>"gracias por utilizar el asistente de estudio."</b>. El menú principal se encuentra dentro de una estructura repetitiva <b>repetir ... hasta que</b>, que mantiene el sistema en funcionamiento mientras el usuario realiza las operaciones disponibles. La condición final del ciclo es <b>hasta que opcion = 8</b>, por lo que, al seleccionar esta opción, el programa termina la repetición y finaliza su ejecución.</p>

<h2 align="center">🧠 Temas aplicados en el proyecto</h2>

### 📦 Variables

<p align="justify">En este proyecto se utilizan variables para controlar la opción seleccionada en el menú, almacenar la cantidad de sesiones registradas, generar identificadores, recorrer los arreglos, buscar registros y comprobar si se encontró una sesión. También se utilizan variables para almacenar el tiempo de estudio y realizar los cálculos de las estadísticas. Cada variable cumple una función específica dentro de las operaciones de gestión académica.</p>

🔢 **Opcion:** Almacena la opción seleccionada por el usuario en el menú principal.

📊 **TotalSesiones:** Almacena la cantidad actual de sesiones registradas.

🆔 **SiguienteID:** Genera los identificadores de las nuevas sesiones de estudio.

🔍 **IDBuscar:** Almacena el identificador introducido por el usuario para buscar, editar, eliminar o consultar una sesión.

🔄 **I:** Funciona como contador en los ciclos <b>para</b> y permite recorrer los registros almacenados.

🔁 **J:** Controla el recorrido utilizado para desplazar los datos durante la eliminación de una sesión.

✅ **Encontrado:** Variable lógica que indica si se encontró una sesión con el identificador solicitado.

⏱️ **TiempoEstudio:** Almacena el tiempo dedicado al estudio, expresado en horas.

📈 **TotalPendientes, TotalProceso y TotalCompletadas:** Se utilizan como contadores para clasificar las sesiones según su estado.

🧮 **TotalHoras:** Acumula el tiempo de estudio de todas las sesiones registradas.

📊 **PromedioHoras:** Almacena el promedio de horas de estudio por sesión.

### 🗃️ Arreglos

<p align="justify">En este proyecto se utilizan ocho arreglos relacionados con la información de cada sesión de estudio. Cada arreglo tiene una capacidad de <b>100 posiciones</b> y utiliza el mismo índice para representar los datos correspondientes a una misma sesión. Por ejemplo, la información de una sesión almacenada en la posición <b>1</b> se encuentra distribuida entre <b>id[1], estudiante[1], materia[1], tema[1], fecha[1], tiempoEstudio[1], estado[1] y observacion[1]</b>. Esta organización mediante arreglos paralelos permite recorrer, buscar, modificar, mostrar y eliminar registros manteniendo la correspondencia entre los datos.</p>

🆔 **ID[100]:** Almacena los identificadores de las sesiones de estudio.

🎓 **Estudiante[100]:** Almacena los nombres de los estudiantes.

📚 **Materia[100]:** Almacena las asignaturas estudiadas.

📝 **Tema[100]:** Almacena los temas trabajados durante las sesiones.

📅 **Fecha[100]:** Almacena las fechas de las sesiones de estudio.

⏱️ **TiempoEstudio[100]:** Almacena el tiempo dedicado al estudio, expresado en horas.

📊 **Estado[100]:** Almacena el estado de cada sesión, como pendiente, en proceso o completado.

📄 **Observacion[100]:** Almacena observaciones adicionales sobre cada sesión.

### 🔀 Estructuras condicionales

<p align="justify">En este proyecto se utilizan las estructuras <b>si</b> y <b>siNo</b> para comprobar si existen sesiones registradas antes de ejecutar determinadas operaciones, identificar coincidencias entre los identificadores, determinar si una sesión fue encontrada y controlar el desplazamiento de los registros durante la eliminación. También se emplean condiciones para clasificar las sesiones según su estado durante el cálculo de las estadísticas. Estas estructuras permiten que el programa responda de manera diferente según los datos almacenados y el resultado de cada comprobación.</p>

### 🔄 Estructuras repetitivas

<p align="justify">En este proyecto se utilizan los ciclos <b>para</b> y <b>repetir ... hasta que</b>. Los ciclos <b>para</b> permiten recorrer los arreglos para mostrar las sesiones, buscar identificadores, editar registros, calcular estadísticas y consultar los detalles de cada sesión. Durante la eliminación, también se utilizan para desplazar los datos de las sesiones posteriores una posición hacia la izquierda. Por otro lado, el ciclo <b>repetir ... hasta que</b> mantiene activo el menú principal y permite ejecutar las diferentes operaciones hasta que el usuario selecciona la opción <b>8) salir</b>.</p>

### 🎯 Estructura según

<p align="justify">El programa utiliza la estructura <b>segun</b> para evaluar el valor almacenado en la variable <b>opcion</b> y ejecutar el bloque de instrucciones correspondiente. Cada caso representa una operación específica del sistema: <b>registrar, editar, eliminar, buscar, listar, ver detalles, mostrar estadísticas o salir</b>. También se utiliza el bloque <b>de otro modo</b> para mostrar el mensaje <b>"opcion no valida."</b> cuando el valor introducido no coincide con ninguna de las opciones definidas en el menú principal.</p>

### 🔢 Dimensionamiento de arreglos

<p align="justify">El programa utiliza la instrucción <b>dimension</b> para establecer una capacidad de <b>100 posiciones</b> en cada uno de los ocho arreglos que almacenan la información de las sesiones. La cantidad de registros activos se controla mediante la variable <b>totalSesiones</b>, por lo que las operaciones recorren las posiciones comprendidas entre la primera y la última sesión registrada. Aunque los arreglos permiten almacenar hasta 100 posiciones, el código actual no incorpora una comprobación que impida registrar más sesiones cuando se alcanza ese límite.</p>

### 🔄 Reorganización de registros

<p align="justify">Cuando se elimina una sesión, el programa utiliza un ciclo <b>para</b> controlado por la variable <b>j</b>, que comienza en la posición del registro seleccionado y llega hasta <b>totalSesiones - 1</b>. En cada repetición, los datos de la posición siguiente se copian sobre la posición actual en los ocho arreglos. De esta forma, las sesiones posteriores ocupan las posiciones anteriores y se mantiene la correspondencia entre los datos de cada registro. Después del desplazamiento, la variable <b>totalSesiones</b> disminuye en uno. En el código actual, no se limpia explícitamente la última posición ocupada y el ciclo exterior de búsqueda no se interrumpe expresamente después de eliminar una sesión.</p>

### 📊 Acumuladores y contadores

<p align="justify">El programa utiliza contadores y acumuladores para generar las estadísticas de estudio. Las variables <b>totalPendientes, totalProceso y totalCompletadas</b> cuentan las sesiones que coinciden con cada uno de los estados establecidos. Por su parte, <b>totalHoras</b> acumula los tiempos de estudio de todos los registros. Finalmente, la variable <b>promedioHoras</b> almacena el resultado de dividir las horas totales entre el número de sesiones registradas. Estos cálculos permiten obtener una visión general de la distribución de las sesiones y del tiempo dedicado al estudio.</p>

<h2 align="center">¿Cómo se implementaron las operaciones crud en el proyecto?</h2>

<p align="justify">Las operaciones <b>crud</b> se implementaron mediante las opciones del menú principal para administrar las sesiones de estudio. La operación <b>crear</b> corresponde a <b>registrar sesión de estudio</b>, donde se introduce la información de una nueva sesión y se le asigna un identificador automático. La operación <b>leer</b> se realiza mediante las opciones <b>buscar sesión de estudio, listar sesiones de estudio y ver detalles</b>, que permiten consultar los registros almacenados. La operación <b>actualizar</b> corresponde a <b>editar sesión de estudio</b>, donde se modifican los datos de una sesión sin cambiar su ID. Finalmente, la operación <b>eliminar</b> se realiza mediante la opción <b>eliminar sesión de estudio</b>, que desplaza los registros posteriores y disminuye el número total de sesiones. Estas operaciones utilizan variables, arreglos, estructuras condicionales y ciclos para gestionar la información almacenada durante la ejecución del programa.</p>

<h2 align="center">Diagrama de flujo del proyecto</h2>

<img src="./asistente_de_estudio.png" alt="diagrama de flujo de asistente de estudio" width="100%">

<h2 align="center">🛡️ Validaciones del programa</h2>

### 📭 No existen sesiones registradas

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar, listar, ver detalles y mostrar estadísticas</b>. El programa comprueba si la variable <b>totalSesiones</b> es igual a <b>0</b>. Si no existen registros, muestra el mensaje <b>"no hay sesiones registradas."</b> y evita continuar con las operaciones que necesitan información almacenada. Esta comprobación permite controlar el caso en que el usuario intenta consultar o administrar sesiones cuando todavía no se ha registrado ninguna.</p>

### ❌ Sesión no encontrada

<p align="justify">Esta comprobación se utiliza en las operaciones de <b>editar, eliminar, buscar y ver detalles</b>. Antes de recorrer los registros, el programa inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b>. Durante el recorrido, compara el identificador de cada sesión con el valor introducido por el usuario. Si encuentra una coincidencia, cambia la variable a <b>Verdadero</b> y ejecuta la operación correspondiente. Si finaliza el recorrido sin encontrar el identificador solicitado, muestra el mensaje <b>"no se encontro una sesion con ese id."</b>. Esta comprobación permite informar al usuario cuando no existe una sesión con el identificador indicado.</p>

### 🔢 Identificador automático

<p align="justify">Al registrar una sesión, el programa utiliza la variable <b>siguienteID</b> para asignar un identificador automáticamente. Su valor inicial es <b>1</b> y aumenta en uno después de cada asignación. El identificador se almacena en el arreglo <b>id</b> y permite localizar la sesión durante las operaciones de edición, eliminación, búsqueda y consulta de detalles. El código actual no incluye una validación específica para comprobar si se ha alcanzado la capacidad máxima de los arreglos antes de registrar una nueva sesión.</p>

### 📊 Clasificación de estados

<p align="justify">Durante el cálculo de las estadísticas, el programa compara el contenido del arreglo <b>estado</b> con las cadenas <b>"pendiente"</b>, <b>"en proceso"</b> y <b>"completado"</b>. Cuando el valor coincide exactamente con alguna de ellas, incrementa el contador correspondiente. El código no incluye una validación que impida introducir otros estados durante el registro o la edición. Por esta razón, los valores diferentes de las tres cadenas establecidas no se contabilizan en ninguno de esos grupos, aunque las sesiones correspondientes sí forman parte del total de registros y sus horas se incluyen en la suma general.</p>

### ⚠️ Capacidad de los arreglos

<p align="justify">Los ocho arreglos del programa están dimensionados para almacenar hasta <b>100 posiciones</b>. Sin embargo, en el código actual no existe una comprobación que evalúe si <b>totalSesiones</b> ha alcanzado la capacidad máxima antes de registrar una nueva sesión. Por tanto, el sistema no impide explícitamente que se intente utilizar una posición fuera del espacio dimensionado. Para garantizar que los registros se mantengan dentro de la capacidad disponible, sería necesario incorporar una comprobación adicional antes de iniciar el registro.</p>

### ⚠️ Tiempo de estudio

<p align="justify">El programa solicita el tiempo de estudio en horas y almacena el dato en el arreglo <b>tiempoEstudio</b>, cuyo tipo es <b>real</b>. Este valor se utiliza posteriormente para calcular las horas totales y el promedio de horas por sesión. No obstante, el código actual no incorpora una comprobación que impida introducir valores negativos o verificar que el tiempo registrado sea válido. En consecuencia, los cálculos estadísticos utilizan los valores almacenados sin realizar una validación adicional sobre ellos.</p>

### ⚠️ Opción inválida

<p align="justify">La estructura <b>segun</b> incluye el bloque <b>de otro modo</b>, que muestra el mensaje <b>"opcion no valida."</b> cuando el usuario introduce un valor que no coincide con las opciones definidas del <b>1 al 8</b>. Esta respuesta permite informar al usuario de que la opción introducida no corresponde a ninguna de las operaciones disponibles en el menú principal.</p>

<h2 align="center">🎯 Objetivo del proyecto</h2>

<p align="justify">El objetivo principal de este proyecto es fortalecer la <b>lógica de programación</b> mediante el desarrollo de un sistema de gestión de sesiones de estudio en <b>pseint</b>. A través de su construcción se busca aplicar los conocimientos adquiridos sobre variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, integrándolos para resolver un problema de organización académica. Además, el proyecto permite comprender cómo registrar, consultar, modificar y eliminar información, así como utilizar contadores, acumuladores y operaciones aritméticas para calcular estadísticas relacionadas con el tiempo de estudio y el estado de las sesiones. De esta manera, se establece una base para desarrollar aplicaciones de seguimiento académico más completas utilizando otros lenguajes y tecnologías.</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=110&section=footer&text=%C2%A9%202026%20%7C%20L%C3%B3gica%20de%20programaci%C3%B3n%20hecha%20en%20pseint%20%7C%20asistente%20de%20estudio&fontSize=14&fontColor=FFFFFF&fontAlignY=87.5"/>