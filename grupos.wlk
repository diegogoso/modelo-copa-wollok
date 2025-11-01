import partidos.*
import equipo.*
import jugadores.*

class Grupo {
  const equipos = #{}
  const partidos = #{}

  method agregarEquipo(equipo) { equipos.add(equipo) }
  method agregarPartido(partido) { partidos.add(partido) }

  method puntosDe(equipo) {
    return partidos.sum({ p =>
      if (p.resultado(equipo, p.otroEquipo(equipo)) == equipo.nombre()) 3
      else if (p.resultado(equipo, p.otroEquipo(equipo)) == "empate") 1
      else 0
    })
  }

  method guerraComercial() {
    equipos.forEach({ e =>
      e.removerJugador(e.jugadorMasCaro())
    })
  }
  method levantarMigracion(cuanto) {
  equipos.filter({ e => e.esConmebol() }).forEach({ e =>
    e.asignarPopularidad(e.popularidad() + cuanto)
    e.cambiarHinchada(
      if (e.tipoDeHinchada() == mercenaria) pechoFrio
      else if (e.tipoDeHinchada() == pechoFrio) entusiasta
      else entusiasta
    )
  })
}
}