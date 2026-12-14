const test = require('node:test');
const assert = require('node:assert/strict');

const EvaluacionResultado = require('../services/EvaluacionResultado');

const preguntas = [
  {
    id: 1,
    respuesta_correcta: 'A',
  },
  {
    id: 2,
    respuesta_correcta: 'B',
  },
  {
    id: 3,
    respuesta_correcta: 'C',
  },
  {
    id: 4,
    respuesta_correcta: 'D',
  },
];

test('calcula correctamente todas las respuestas correctas', () => {
  const respuestas = [
    { pregunta_id: 1, respuesta: 'A' },
    { pregunta_id: 2, respuesta: 'B' },
    { pregunta_id: 3, respuesta: 'C' },
    { pregunta_id: 4, respuesta: 'D' },
  ];

  const evaluacion = new EvaluacionResultado(
    preguntas,
    respuestas,
    70
  );

  const resultado = evaluacion.obtenerResultado();

  assert.equal(resultado.respuestasCorrectas, 4);
  assert.equal(resultado.totalPreguntas, 4);
  assert.equal(resultado.puntaje, 100);
  assert.equal(resultado.estado, 'Aprobado');
});

test('calcula correctamente una evaluación no aprobada', () => {
  const respuestas = [
    { pregunta_id: 1, respuesta: 'A' },
    { pregunta_id: 2, respuesta: 'X' },
    { pregunta_id: 3, respuesta: 'X' },
    { pregunta_id: 4, respuesta: 'X' },
  ];

  const evaluacion = new EvaluacionResultado(
    preguntas,
    respuestas,
    70
  );

  const resultado = evaluacion.obtenerResultado();

  assert.equal(resultado.respuestasCorrectas, 1);
  assert.equal(resultado.puntaje, 25);
  assert.equal(resultado.estado, 'No aprobado');
});

test('aprueba cuando alcanza exactamente el puntaje mínimo', () => {
  const respuestas = [
    { pregunta_id: 1, respuesta: 'A' },
    { pregunta_id: 2, respuesta: 'B' },
    { pregunta_id: 3, respuesta: 'C' },
    { pregunta_id: 4, respuesta: 'X' },
  ];

  const evaluacion = new EvaluacionResultado(
    preguntas,
    respuestas,
    75
  );

  const resultado = evaluacion.obtenerResultado();

  assert.equal(resultado.puntaje, 75);
  assert.equal(resultado.estado, 'Aprobado');
});

test('maneja respuestas incompletas sin generar error', () => {
  const respuestas = [
    { pregunta_id: 1, respuesta: 'A' },
  ];

  const evaluacion = new EvaluacionResultado(
    preguntas,
    respuestas,
    70
  );

  const resultado = evaluacion.obtenerResultado();

  assert.equal(resultado.respuestasCorrectas, 1);
  assert.equal(resultado.puntaje, 25);
  assert.equal(resultado.estado, 'No aprobado');
});

test('identifica correctamente respuestas incorrectas', () => {
  const respuestas = [
    { pregunta_id: 1, respuesta: 'X' },
    { pregunta_id: 2, respuesta: 'X' },
    { pregunta_id: 3, respuesta: 'X' },
    { pregunta_id: 4, respuesta: 'X' },
  ];

  const evaluacion = new EvaluacionResultado(
    preguntas,
    respuestas,
    70
  );

  const resultado = evaluacion.obtenerResultado();

  assert.equal(resultado.respuestasCorrectas, 0);
  assert.equal(resultado.puntaje, 0);
  assert.equal(resultado.estado, 'No aprobado');
});