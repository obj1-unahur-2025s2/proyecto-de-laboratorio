import areas-y-roles.*
// completar

class Investigador {
    const property cantidadDeProyectosDirigidos
    const property tieneEstudiosDePosgrado
    const property aniosDeExperiencia
    var rol

    // const rolesPermitidos = #{jefeDeLaboratorio, coordinadorTecnico, asistenteCientifico}
    // method rolesPermitidos() = #{jefeDeLaboratorio, coordinadorTecnico, asistenteCientifico}
    
    method sueldoPorMes() = rol.sueldo()

    method rol() = rol
    method rol(unRol) {
        if(!rolesPermitidos.rolesPermitidos().contains(unRol)) { 
            throw new Exception(message="Rol no permitido")
        }
        rol = unRol
        /*
        if(rol == jefeDeLaboratio || rol == coordinadorTecnico || rol == asistenteCientifico) {
            rol = unRol    
        } else {
            self.error("Rol no permitido")
        }
        */
    }

    method estaAltamenteCalificado() = cantidadDeProyectosDirigidos > 5 && rol.condicionAdicional(self)
}

// const invest1 = new Investigador(...)
// const invest2 = new Investigador(...)
// const invest3 = new Investigador(...)