import jugadores.*
import partidos.*
import grupos.*
class Equipo {
    var property nombre 
    
 const jugadoresInternos = #{}
        
    method agregarJugador(unJugador) {
       jugadoresInternos.add(unJugador)
    }
    method removerJugador(unJugador) {
        if (jugadoresInternos.contains(unJugador)) {
            jugadoresInternos.remove(unJugador)
        }
    }
    method jugadoresValiosos() = jugadoresInternos.filter({j => j.cotizacion() > 100})
    method cotizacionesValiosas() = self.jugadoresValiosos().map({j => j.cotizacion()})
    method valoracion() = self.cotizacionesValiosas().sum()
    method potencial()
    method esConmebol() = false

    method jugadoresInternos() = jugadoresInternos
    method jugadorMasCaro() {
        return self.jugadoresInternos().max({ j => j.cotizacion() })
}

}
class EquipoEuropeo inherits Equipo {
    
    var cantidadDeChampions  = 1 
    method ganarChampions() {
        cantidadDeChampions = cantidadDeChampions + 1
    }
    override method potencial() = self.valoracion() * cantidadDeChampions        
       
    
}
class EquipoConmebol inherits Equipo {
    
    var popularidadActual = 1
    var estiloDeHinchada = pechoFrio
    method cambiarHinchada(nuevaHinchada) {estiloDeHinchada = nuevaHinchada}
    method asignarPopularidad(nuevaPopularidad) {popularidadActual = nuevaPopularidad}
    method popularidad() = popularidadActual
    method tipoDeHinchada() = estiloDeHinchada
    override method potencial() = self.valoracion() * estiloDeHinchada.motivacion(self.popularidad(), self.valoracion())
    override method esConmebol() = true
}
    
object entusiasta {
  method motivacion(popularidad, valoracion) = popularidad * popularidad
}

object pechoFrio {
  method motivacion(popularidad, valoracion) = (popularidad / 10).max(1)
}

object mercenaria {
  method motivacion(popularidad, valoracion) = valoracion / 100
}
object fanatica { // agregado inventado
    method motivacion(popularidad, valoracion) = (popularidad + valoracion) / 2
}
class EquipoEEUU inherits Equipo{
    
    const habitantes
    override method potencial() = self.valoracion() * habitantes
    
}
class EquipoRestoDelMundo inherits Equipo{
    
    
    override method potencial() = self.valoracion()
    
}