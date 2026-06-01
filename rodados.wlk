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
  var tanqueAdicional
  method capacidad() = if(tanqueAdicional) 3 else 4
  method velocidad() = if(tanqueAdicional) 120 else 110
  method peso() = 1200 + if(tanqueAdicional) 150 else 0
  method color() = "azul"
}
object trafic{
  var interior = comodo
  var motor = pulenta
  method cambiarInterior(nuevoInterior){
    interior = nuevoInterior
  }
  method cambiarMotor(nuevoMotor) {
    motor = nuevoMotor
  }
  method interior() = interior
  method motor() = motor
  method capacidad() = self.interior().capacidad()
  method velocidad() = self.motor().velocidad()
  method peso() = 4000 + self.motor().peso() + self.interior().peso()
  method color() = "blanco"
}
object comodo {
  method capacidad() = 5
  method peso() = 700
}
object popular {
  method capacidad() = 12
  method peso() = 1000
}
object pulenta {
  method peso() = 800
  method velocidad() = 130
}
object bataton {
  method peso() = 500
  method velocidad() = 80
}
class AutoEspecial {
  const property  capacidad = 0
  const property  velocidad = 0
  const property  peso = 0
  var property  color = ""
}
class Dependencia{
  const flotaRodados = []
  const empleados
  const registrosPedidos = []

  method agregarAFlota(rodado) {
    flotaRodados.add(rodado)
  }
  method quitarDeFlota(rodado) {
    flotaRodados.remove(rodado)
  }
  method pesoTotalFlota() {
    return flotaRodados.sum({f=>f.peso()})
  }
  method estaBienEquipada() {
    return flotaRodados.size() > 3 and self.puedenIra(100)
  }
  method puedenIra(velocidad) {
    return flotaRodados.all({f=>f.velocidad() >= velocidad})
  }
  method capacidadTotalEnColor(color) {
      return self.colorInidicado(color).sum({f=>f.capacidad()})
  }
  method colorInidicado(color){
    return flotaRodados.filter({f=>f.color() == color})
  }
  method colorDelRodadoMasRapido() {
    return self.rodadoMasRapido().color()
  }
  method rodadoMasRapido() {
    return flotaRodados.max({f=>f.velocidad()}) 
  }
  method capacidadFaltante(){
    return  empleados - self.capacidadSumadaDeFlota()
  }
  method capacidadSumadaDeFlota() {
    return flotaRodados.sum({f=>f.capacidad()})
  }
  method esGrande() {
    return flotaRodados.size() > 4 and empleados >= 40
  }
  //PEDIDOS
  method agregarPedido(nuevoPedido) {
    registrosPedidos.add(nuevoPedido)
  } 
  method quitarPedido(pedidoAQuitar) {
    registrosPedidos.remove(pedidoAQuitar)
  }
  method totalPasajerosPedido() {
    return registrosPedidos.size({r=>r.pasajeros()})
  }
  method pedidosNoSatisfechos() {
    return registrosPedidos.filter({p=>self.rodadoNoPuedenSatisfacer(p)})
  } 
  method rodadoNoPuedenSatisfacer(pedido){
    return flotaRodados.all({r=>not pedido.puedeSatisfacer(r)})
  } 
  method todosPedidosRegistradosTienenIncompatibilidad(color) {
    return registrosPedidos.all({p=>p.coloresIncompatibles(color)})
  }
  method relajarPedidos() {
    registrosPedidos.forEach({p=>p.relajar()})
  }

}
class Pedido{
  //DISTANCIA/TIEMPO/PASAJEROS/COLORES
  var property distancia = 0
  var property tiempo = 0
  var property pasajeros = 0 
  var property coloresIncompatibles = []
  method velocidad() {
    return distancia / tiempo    
  }
  method puedeSatisfacer(auto) {
    return (auto.velocidad() >= self.velocidad() + 10) and (self.pasajeros() <= auto.capacidad()) and not coloresIncompatibles.contains(auto.color())
  }
  method acelerar() {
    tiempo -= 1
  }
  method relajar() {
    tiempo += 1   
  }
}
