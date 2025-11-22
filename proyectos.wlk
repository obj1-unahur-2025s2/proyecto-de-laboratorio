// completar

class Proyecto { // abstracta
    const property duracion
    const property presupuestoBase
    const property investigadoresAsociados = #{}
    var property areaCientifica
 
    method agregarInvestigador(unInvestigador) {
        investigadoresAsociados.add(unInvestigador)
    }
    method removerInvestigador(unInvestigador) {
        investigadoresAsociados.remove(unInvestigador)
    }

    method cantidadDeInvestigadoresAltamenteCalificados() = investigadoresAsociados.count({unInvestigador => unInvestigador.estaAlatamenteCalificado()})

    method esPrioritario()
}

class ProyectoDeInvestigacion inherits Proyecto {
    const property experimentos = []

    method agregarExperimento(unExperimento) {
        experimentos.add(unExperimento)
    }
    method removerExperimento(unExperimento) {
        experimentos.remove(unExperimento)
    }

    override method esPrioritario() = duracion > 10 && experimentos.size() >= 4
}

class ProyectoDeAplicacion inherits Proyecto {
    const property cantidadDeColaboradores

    method esUnProyectoGrande() = cantidadDeColaboradores > 2 && investigadoresAsociados.size() >= 3

    override method esPrioritario() = areaCientifica.esEstrategica() && self.esUnProyectoGrande()
}

