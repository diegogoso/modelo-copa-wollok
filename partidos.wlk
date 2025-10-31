
import equipo.*
class Partido {
    method resultado(equipoA, equipoB) {
        if (equipoA.potencial() > equipoB.potencial() * 1.2) {
            return equipoA.nombre()
        } else if (equipoB.potencial() > equipoA.potencial() * 1.2) {
            return equipoB.nombre()
        } else {
            return "empate"
        }
    }
}
