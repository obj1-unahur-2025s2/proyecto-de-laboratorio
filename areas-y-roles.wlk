// completar

class AreaCientifica {
    const property nombre
    const property esEstrategica
}

object jefeDeLaboratorio {
    method sueldo() = 2000

    method condicionAdicional(unInvestigador) = unInvestigador.tieneEstudiosDePosgrado()
}

object coordinadorTecnico {
    method sueldo() = 1600

    method condicionAdicional(unInvestigador) = unInvestigador.aniosDeExperiencia() >= 3
}

object asistenteCientifico {
    method sueldo() = 1100

    method condicionAdicional(unInvestigador) = true
}

object rolesPermitidos {
    method rolesPermitidos() = #{jefeDeLaboratorio, coordinadorTecnico, asistenteCientifico}
}