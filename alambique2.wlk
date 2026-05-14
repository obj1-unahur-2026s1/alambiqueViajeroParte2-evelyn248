import elAlambiqueViajero.*

object centroDeInscripccion {
    var ciudadActual = paris

    var inscriptos = []
    var rechazados = []

    method inscribir(vehiculo) {
        if (ciudadActual.puedeLlegar(vehiculo)) inscriptos.add(vehiculo)
        else rechazados.add(vehiculo)
    }

    method replanificar(nuevaCiudad) {
        ciudadActual = nuevaCiudad
        var todosLosVehiculos = inscriptos + rechazados
        inscriptos.clear()
        rechazados.clear()
        todosLosVehiculos.forEach({ v => self.inscribir(v) })
    }

    //LA REALIZACION DE LA CARRERA

    method realizarCarrera() {
        inscriptos.forEach({ v => v.desgaste() })
    }

    method ganador() = inscriptos.min({ v => v.tiempo(ciudadActual) }) // Busca el menor tiempo [9, 10]
}