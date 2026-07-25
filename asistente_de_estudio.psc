Algoritmo asistente_de_estudio
	Definir opcion, totalSesiones, i, j, idBuscar, siguienteID Como Entero
	Definir encontrado Como Logico
	Definir tiempoEstudio Como Real
	Definir id Como Entero
	Definir estudiante, materia, tema, fecha, estado, observacion Como Cadena
	Dimension id[100]
	Dimension estudiante[100]
	Dimension materia[100]
	Dimension tema[100]
	Dimension fecha[100]
	Dimension tiempoEstudio[100]
	Dimension estado[100]
	Dimension observacion[100]
	totalSesiones <- 0
	siguienteID <- 1
	//-----------------------------------------//
	//--|menu_principal_asistente_de_estudio|--//
	//-----------------------------------------//
	Repetir
		Escribir "menu principal asistente de estudio"
		Escribir "1) registrar sesion de estudio"
		Escribir "2) editar sesion de estudio"
		Escribir "3) eliminar sesion de estudio"
		Escribir "4) buscar sesion de estudio"
		Escribir "5) listar sesiones de estudio"
		Escribir "6) ver detalles"
		Escribir "7) mostrar estadisticas"
		Escribir "8) salir"
		Escribir "seleccione una opcion:"
		Leer opcion
		Segun opcion Hacer
			//------------------------------//
			//--|registrar_sesion_estudio|--//
			//------------------------------//
			1:
				Escribir "registrar sesion de estudio"
				id[totalSesiones + 1] <- siguienteID
				siguienteID <- siguienteID + 1
				Escribir "ingrese el nombre del estudiante:"
				Leer estudiante[totalSesiones + 1]
				Escribir "ingrese la materia:"
				Leer materia[totalSesiones + 1]
				Escribir "ingrese el tema estudiado:"
				Leer tema[totalSesiones + 1]
				Escribir "ingrese la fecha:"
				Leer fecha[totalSesiones + 1]
				Escribir "ingrese el tiempo de estudio (horas):"
				Leer tiempoEstudio[totalSesiones + 1]
				Escribir "ingrese el estado (pendiente/en proceso/completado):"
				Leer estado[totalSesiones + 1]
				Escribir "ingrese una observacion:"
				Leer observacion[totalSesiones + 1]
				totalSesiones <- totalSesiones + 1
				Escribir "sesion de estudio registrada correctamente."
			//---------------------------//
			//--|editar_sesion_estudio|--//
			//---------------------------//
			2:
				Escribir "editar sesion de estudio"
				Si totalSesiones = 0 Entonces
					Escribir "no hay sesiones registradas."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalSesiones Hacer
						Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",tema[i]," | ",fecha[i]," | ",tiempoEstudio[i]," | ",estado[i]
					FinPara
					Escribir "ingrese el id de la sesion:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalSesiones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "nuevo estudiante:"
							Leer estudiante[i]
							Escribir "nueva materia:"
							Leer materia[i]
							Escribir "nuevo tema:"
							Leer tema[i]
							Escribir "nueva fecha:"
							Leer fecha[i]
							Escribir "nuevo tiempo de estudio:"
							Leer tiempoEstudio[i]
							Escribir "nuevo estado:"
							Leer estado[i]
							Escribir "nueva observacion:"
							Leer observacion[i]
							Escribir "sesion editada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una sesion con ese id."
					FinSi
				FinSi
			//-----------------------------//
			//--|eliminar_sesion_estudio|--//
			//-----------------------------//
			3:
				Escribir "eliminar sesion de estudio"
				Si totalSesiones = 0 Entonces
					Escribir "no hay sesiones registradas."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalSesiones Hacer
						Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",tema[i]," | ",fecha[i]," | ",tiempoEstudio[i]," | ",estado[i]
					FinPara
					Escribir "ingrese el id:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalSesiones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalSesiones Entonces
								Para j <- i Hasta totalSesiones-1 Hacer
									id[j] <- id[j+1]
									estudiante[j] <- estudiante[j+1]
									materia[j] <- materia[j+1]
									tema[j] <- tema[j+1]
									fecha[j] <- fecha[j+1]
									tiempoEstudio[j] <- tiempoEstudio[j+1]
									estado[j] <- estado[j+1]
									observacion[j] <- observacion[j+1]
								FinPara
							FinSi
							totalSesiones <- totalSesiones - 1
							Escribir "sesion eliminada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una sesion con ese id."
					FinSi
				FinSi
			//---------------------------//
			//--|buscar_sesion_estudio|--//
			//---------------------------//
			4:
				Escribir "buscar sesion de estudio"
				Si totalSesiones = 0 Entonces
					Escribir "no hay sesiones registradas."
				SiNo
					Escribir "ingrese el id:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalSesiones Hacer
						Si id[i]=idBuscar Entonces
							encontrado <- Verdadero
							Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",tema[i]," | ",fecha[i]," | ",tiempoEstudio[i]," | ",estado[i]," | ",observacion[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una sesion con ese id."
					FinSi
				FinSi
			//-----------------------------//
			//--|listar_sesiones_estudio|--//
			//-----------------------------//
			5:
				Escribir "listar sesiones de estudio"
				Si totalSesiones = 0 Entonces
					Escribir "no hay sesiones registradas."
				SiNo
					Para i <- 1 Hasta totalSesiones Hacer
						Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",tema[i]," | ",fecha[i]," | ",tiempoEstudio[i]," | ",estado[i]," | ",observacion[i]
					FinPara
				FinSi
			//-------------------------//
			//--|ver_detalles_sesion|--//
			//-------------------------//
			6:
				Escribir "ver detalles de la sesion"
				Si totalSesiones = 0 Entonces
					Escribir "no hay sesiones registradas."
				SiNo
					Escribir "ingrese el id:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalSesiones Hacer
						Si id[i]=idBuscar Entonces
							encontrado <- Verdadero
							Escribir "id: ",id[i]
							Escribir "estudiante: ",estudiante[i]
							Escribir "materia: ",materia[i]
							Escribir "tema: ",tema[i]
							Escribir "fecha: ",fecha[i]
							Escribir "tiempo de estudio: ",tiempoEstudio[i]," horas"
							Escribir "estado: ",estado[i]
							Escribir "observacion: ",observacion[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una sesion con ese id."
					FinSi
				FinSi
			//--------------------------//
			//--|mostrar_estadisticas|--//
			//--------------------------//
			7:
				Escribir "mostrar estadisticas"
				Si totalSesiones = 0 Entonces
					Escribir "no hay sesiones registradas."
				SiNo
					totalPendientes <- 0
					totalProceso <- 0
					totalCompletadas <- 0
					totalHoras <- 0
					Para i <- 1 Hasta totalSesiones Hacer
						totalHoras <- totalHoras + tiempoEstudio[i]
						Si estado[i]="pendiente" Entonces
							totalPendientes <- totalPendientes + 1
						FinSi
						Si estado[i]="en proceso" Entonces
							totalProceso <- totalProceso + 1
						FinSi
						Si estado[i]="completado" Entonces
							totalCompletadas <- totalCompletadas + 1
						FinSi
					FinPara
					promedioHoras <- totalHoras / totalSesiones
					Escribir "estadisticas generales"
					Escribir "total de sesiones: ",totalSesiones
					Escribir "sesiones pendientes: ",totalPendientes
					Escribir "sesiones en proceso: ",totalProceso
					Escribir "sesiones completadas: ",totalCompletadas
					Escribir "horas totales de estudio: ",totalHoras
					Escribir "promedio de horas por sesion: ",promedioHoras
				FinSi
			//------------------------------//
			//--|salir_del_menu_principal|--//
			//------------------------------//
			8:
				Escribir "gracias por utilizar el asistente de estudio."
			De Otro Modo:
				Escribir "opcion no valida."
		FinSegun
	Hasta Que opcion = 8
FinAlgoritmo