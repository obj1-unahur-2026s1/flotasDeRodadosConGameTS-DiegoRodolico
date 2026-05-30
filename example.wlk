// class Rodados {
  //CAPACIDAD/VELOCIDADMAXIMA/COLOR/PESO
// }
class Corsa {
  var color = 0
  method pintarColor(nuevoColor) {
    color = nuevoColor
  }
  method color() = color
  method capacidad() = 4
  method velocidad() = 150
  method peso() = 1300

}
class Kwid {
  var tanqueAdicional = false
  method tieneTanqueAdicional() = tanqueAdicional
  method capacidad() {
    if (!self.tieneTanqueAdicional()){
      return 4
    }
    else{
      return 3
    }
  }
}