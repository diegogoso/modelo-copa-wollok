/*Más allá de los diferentes recursos y estrategias con lo que cada
equipo encara un partido, la predicción para cualquier partido es
que gana el equipo que tenga más de un 20% de potencial que el otro
 equipo. En caso que no suceda para ninguno de los dos equipos
 el resultado esperado es empate.  */
import equipo.*
class Partido {
    method resultado(equipoA, equipoB) {
        if (equipoA.potencial() > equipoB.potencial() * 1.2) {
            return equipoA
        } else if (equipoB.potencial() > equipoA.potencial() * 1.2) {
            return equipoB
        } else {
            return "empate"
        }
    }
}
