class EvaluacionResultado {
  constructor(preguntas, respuestas, puntajeMinimo) {
    this.preguntas = preguntas;
    this.respuestas = respuestas;
    this.puntajeMinimo = Number(puntajeMinimo);
  }

  calcularRespuestasCorrectas() {
    let correctas = 0;

    this.preguntas.forEach((pregunta) => {
      const respuestaUsuario = this.respuestas.find(
        (respuesta) =>
          Number(respuesta.pregunta_id) === Number(pregunta.id)
      );

      if (
        respuestaUsuario &&
        respuestaUsuario.respuesta === pregunta.respuesta_correcta
      ) {
        correctas++;
      }
    });

    return correctas;
  }

  calcularPuntaje() {
    if (this.preguntas.length === 0) {
      return 0;
    }

    const correctas = this.calcularRespuestasCorrectas();

    return (correctas / this.preguntas.length) * 100;
  }

  determinarEstado(puntaje) {
    return puntaje >= this.puntajeMinimo
      ? 'Aprobado'
      : 'No aprobado';
  }

  obtenerResultado() {
    const respuestasCorrectas = this.calcularRespuestasCorrectas();
    const puntaje =
      (respuestasCorrectas / this.preguntas.length) * 100;

    return {
      respuestasCorrectas,
      totalPreguntas: this.preguntas.length,
      puntaje,
      estado: this.determinarEstado(puntaje),
    };
  }
}

module.exports = EvaluacionResultado;