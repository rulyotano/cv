#import "../lib/neat.typ": contact-info, cv, event, item-pills, item-with-level, secret, social-links

#show: cv.with(
  firstname: "Rachel",
  lastname: "Bolufé Torres",
  position: "Profesora e Investigadora",
  email: secret("emailrachel"),
  phone: secret("phonerachel"),
  address: "Madrid, España",
  links: (
    ("linkedin", "Linkedin", "https://www.linkedin.com/in/rachel-boluf%C3%A9-torres-5b6611a7/"),
  ),
  accent: rgb(77, 111, 196),
  lang: "es",
  sidebar: [
    = Sobre mí

    Soy una profesora e investigadora apasionada por la biología y la antropología física. Me gusta la investigación, el aprendizaje y la enseñanza.

    = Contacto

    #contact-info()

    = Titulación

    *MSc.:* Antropología Física y Evolución Humanas

    *Lic.:* Biología

    = Idiomas

    #item-with-level("Español", 5, subtitle: "Nativo")
    #item-with-level("Portugués", 4, subtitle: "Profesional")
    #item-with-level("Inglés", 2, subtitle: "Básico")

    = Campos

    #item-pills(("Investigación", "Profesorado"))

    = Social

    #social-links()
  ],
)

= Experiencia

#event(
  date: [Nov 2023 - Present],
  title: [Profesora],
  org: [Academia Stellar (#link("https://academiastellar.com/")[academiastellar.com])],
)[
  - Profesora de Refuerzo de ciencias para estudiantes de universidades como Francisco de Vitoria, Europea de Madrid, Alfonso X, Autónoma y Complutense.
  - Ayuda a preparación de exámenes como selectividad o MIR.
]

#event(
  date: [Nov 2023 - Present],
  title: [Profesora],
  org: [Academia Inverxo (#link("https://centroinverxo.com/")[centroinverxo.com])],
)[
  - Profesora de Refuerzo, con especialización en estudiantes con necesidades educativas.
]

#event(
  date: [Feb 2020 - Jun 2022],
  title: [Profesora de Ciencias],
  org: [Mas Que Clases (#link("https://masqueclases.es/")[masqueclases.es])],
)[
  - Enseñanza de refuerzo para ciencias a alumnos Bachillerato, ESO y primaria.
]

#event(
  date: [2019 - 2020],
  title: [Prácticas curriculares],
  org: [Universidad Complutense de Madrid (#link("https://www.ucm.es/")[ucm.es])],
)[
  - Proyecto TFM: Edad al matrimonio y parentesco biológico en matrimonios consanguíneos en España Central.
]

#event(
  date: [Nov 2018 - Jun 2019],
  title: [Profesora de Apoyo Escolar],
  org: [Academia Torrejón (#link("https://www.facebook.com/academiatorrejon/?locale=es_ES")[fb/academiatorrejon])],
)[
  - Apoyo escolar de Matemáticas, Física-Química, Geología-Biología y Lengua para primaria, ESO y Bachillerato
]

#event(
  date: [Dic 2016 - Jul 2018],
  title: [Profesora de Español],
  org: [Excellent Global (*Brasil*) (#link("https://excellentglobal.com.br/")[excellentglobal])],
)[
  - Profesora de Español en escuela de Idiomas.
]

#event(
  date: [Sep 2015 - Nov 2016],
  title: [Investigadora],
  org: [Instituto de Geología y Paleontología (*Cuba*) (#link("https://www.igp.minem.cu/")[igp])],
)[
  - Investigaciones paleontológicas de fósiles de corales y vertebrados superiores.
  - Parte del equipo que realizó el Catálogo de Foraminíferos y Equinodermos Fósiles de Cuba.
  - Proyecto con estudiantes de primaria, ESO y bachillerato para fomentar la inserción a carreras relacionadas con las investigaciones paleontológicas.
]

#event(
  date: [Jun 2014 - Jun 2015],
  title: [Prácticas curriculares],
  org: [Instituto Cubano de Antropología (*Cuba*) (#link("https://www.cips.cu/instituto-cubano-de-antropologia/")[ican])],
)[
  - Realización de la Tesis de Diploma: Morfometría Geométrica Cráneo-Facial y Estimación de la Estatura en Poblaciones Aborígenes Pescadores-Recolectores del Occidente de Cuba.
]

#event(
  date: [Jun - Ago 2013],
  title: [Prácticas curriculares],
  org: [Instituto de Neurología y Neurocirugía (*Cuba*) (#link("https://instituciones.sld.cu/ineuro/")[ineuro])],
)[
  - Diagnóstico molecular y seguimiento nutricional en niños con Distrofia muscular de Duchenne.
]

= Educación

#event(
  date: [Sep 2018 - Jul 2020],
  title: [Graduada de MSc. Máster en Antropología Física y Evolución Humanas],
  org: [#link("https://www.uam.es/")[UAM.es]],
)[
  - El Máster en Antropología Física y Evolución Humana de la UAM ofrece formación sobre la variabilidad, evolución y diversidad genética y ecológica del ser humano, con asignaturas en antropología genética, ecológica, esquelética y forense, combinando teoría evolutiva y práctica de laboratorio y campo.
]

#event(
  date: [2010 - 2015],
  title: [Graduada de Lic. Biología],
  org: [#link("https://www.uh.cu/carrera/biologia/")[uh.cu/Fbio]],
)[
  - En la Licenciatura en Biología de la Universidad de la Habana se ofrece formación sobre campos generales de ciencias biológicas, incluyendo: genética, microbiología, botánica, zoología, ecología, bioquímica, fisiología, biología celular y molecular.
]

= Materiales Especializados en Educación

#event(
  title: [Primaria],
)[
  - Lengua
  - Mates
  - Inglés
  - Ciencia
]

#event(
  title: [ESO],
)[
  - Matemáticas
  - Física y química
  - Biología y Geología
  - Lengua
  - Apoyo general
]

#event(
  title: [Universidad],
)[
  - Anatomía
  - Genética molecular
  - Genética de poblaciones
  - Estadística (bioestadística, estadística multivariada)
  - Osteología
  - Paleontología
  - Evolución humana
  - Antropología física
]
