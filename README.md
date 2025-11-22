[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/Av-074IJ)
# **🔬 Sistema de Gestión de Proyectos del Laboratorio**

El **Instituto “Ciencia sin Fronteras”** busca modernizar su sistema de gestión de proyectos. Con investigaciones en diversas áreas y equipos interdisciplinarios, desean implementar una herramienta que les permita organizar, evaluar y optimizar sus trabajos.

En este contexto, se propone modelar los proyectos del laboratorio, describiendo sus características esenciales, las relaciones entre ellos y los investigadores que participan. Por el momento, existen **dos tipos de proyectos**: **de investigación** o **de aplicación**. El sistema no debe permitir crear un proyecto si no pertenece a alguno de estos dos tipos.

De cada proyecto nos interesa saber:

* Su **duración** (en meses)

* El **presupuesto base** (en dólares)

* Un grupo de **investigadores asociados al proyecto.**

* El **área científica** en la que se desarrolla

* La **cantidad de investigadores altamente calificados.**

---

### **🧬 Proyectos de Investigación**

En los proyectos de investigación se debe registrar:

* Una **lista de experimentos** incluidos (cada experimento se representa por su nombre en texto)

---

### **⚙️ Proyectos de Aplicación**

Por otro lado, en los proyectos de aplicación se debe conocer:

* La **cantidad de colaboradores externos** involucrados

* Si **es un proyecto grande** o no. Esto se determina si tiene más de 2 colaboradores externos y al menos 3 investigadores asociados.

---

### **⚙️ Áreas científicas**

Tenemos también las áreas científicas donde se puede desarrollar un proyecto. De estas nos interesa saber:

* Su **nombre**, en formato de texto

* Si **es estratégica** o no

---

### **🔝 Proyectos prioritarios del laboratorio**

Queremos saber si un proyecto es considerado **prioritario dentro del laboratorio**. Las condiciones dependen del tipo de proyecto:

#### **🧬 Proyecto de Investigación**

* Tiene **más de 10 meses de duración**

* Tiene **al menos 4 experimentos incluídos.**

#### **⚙️ Proyecto de Aplicación**

* Si es **de un área estratégica**

* Es un **proyecto grande.**

---

### **⚠️Checkpoint 1:**

#### ✅Primer *commit* al repositorio.

#### **🧪 Tests sugeridos**

* Un proyecto de investigación de 4 meses de duración con $5000 de costo base, con un jefe de laboratorio y un asistente científico asociados, del área de Genética que no es estratégica y 4 experimentos incluídos NO es prioritario.

* Un proyecto de aplicación de 6 meses, un costo base de $50000, 3 colaboradores externos, dos coordinadores técnicos y un asistente científico asociados, del área de Informática que es estratégica es un proyecto prioritario.

* El mismo proyecto de aplicación, pero del área de Nutrición la cual no es estratégica NO es prioritario.

---

## **👩‍🔬 Investigadores responsables**

Cada proyecto tiene un grupo de **investigadores asociados**, quienes participan del desarrollo del mismo.

De cada investigador nos interesa saber:

* La **cantidad de proyectos dirigidos**

* Si **tiene estudios de posgrado** o no

* Sus **años de experiencia.**

* Su **rol**, los cuales veremos más adelante.

* Su **sueldo por mes,** definido también por su rol.

El investigador puede cambiar de rol. Si se intenta asignar un rol distinto a los posibles, el sistema debe **lanzar un error**.

Además, un investigador puede estar **altamente calificado.** Esto ocurre si dirigió más de 5 proyectos y **cumple con la condición adicional de su rol** mencionada debajo**.**

---

## **🧫 Roles**

Cada investigador tiene un rol asignado. Cada uno de ellos tiene un **sueldo por mes** y una **condición adicional para estar altamente calificado.** Los posibles roles son los siguientes:

* **🧠 Jefe de laboratorio:** tiene un sueldo por mes de U$D 2000 y su condición adicional es que debe contar con estudios de posgrado.

* **⚙️ Coordinador técnico:** tiene un sueldo por mes de U$D 1600 y su condición adicional es que debe contar con al menos 3 años de experiencia.

* **🧍‍♂️ Asistente científico:** tiene un sueldo por mes de U$D 1100 y no tiene condición adicional.

---

### **⚠️Checkpoint 2:**

#### ✅Segundo *commit* al repositorio.

#### **🧪 Tests sugeridos**

* Un jefe de laboratorio con 6 proyectos dirigidos, 5 años de experiencia y estudios superiores es considerado altamente calificado

* Un coordinador técnico con 7 proyectos dirigidos, estudios de posgrado, pero solo 2 años de experiencia no es considerado altamente calificado.

* Un asistente científico con 8 proyectos dirigidos, sin estudios de posgrado y 2 años de experiencia es considerado altamente calificado.

---

### **💵 Calcular el presupuesto total de un proyecto**

El presupuesto total se calcula a partir de su **presupuesto base**.  
Luego se **suman el valor de los sueldos de los investigadores asociados multiplicado por la cantidad de meses que durará el proyecto**. Si el proyecto es **de aplicación**, el costo total se divide entre el laboratorio y la cantidad de colaboradores externos que tenga (o sea, costo total / (cantidad de colaboradores externos \+ 1)).

---

### **⚠️Checkpoint 3:**

#### ✅Tercer *commit* al repositorio.

#### **🧪 Tests sugeridos**

* El mismo proyecto de investigación mencionado más arriba (4 meses de duración con $5000 de costo base, con un jefe de laboratorio y un asistente científico asociados) devuelve un presupuesto total de $17400

* El mismo proyecto de aplicación mencionado más arriba (6 meses, un costo base de $50000, 3 colaboradores externos, dos coordinadores técnicos y un asistente científico asociados) devuelve un presupuesto total de $18950 ($75800 total dividido 4, los 3 colaboradores \+ el propio laboratorio)

---

### **🥽 Proyectos de Desarrollo de Producto**

Queremos agregar además los **proyectos de desarrollo de producto**, un nuevo **subtipo de proyectos de aplicación**.  
Estos tendrán como dato adicional la **cantidad de prototipos a construir**.

#### **Modificaciones en los requerimientos**

**Proyectos prioritarios del laboratorio:**  
Para este tipo de proyectos, la condición cambia. Deben tener:

* **Al menos 2** investigadores asociados **altamente calificados.**

* **Más de 5 prototipos a construir**

**Presupuesto:**  
Se le agrega un **10% adicional al presupuesto total** si el proyecto es prioritario.

---

### **⚠️Checkpoint 4:**

#### ✅Cuarto *commit* al repositorio.

#### **🧪 Tests sugeridos**

* Un proyecto de desarrollo con 10 meses de duración, un presupuesto base de $100000, un jefe de laboratorio con 6 proyectos dirigidos y estudios de posgrado, un coordinador técnico con 7 proyectos y 2 años de experiencia, un asistente científico con 8 proyectos dirigidos, del área de Informática (estratégica), 4 colaboradores externos y 6 prototipos a construir, comprobar:  
  1. Es un proyecto prioritario.  
  2. El presupuesto total es de $32340 ($29400 \+ 10%)