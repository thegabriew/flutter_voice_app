enum CommandLabel {
  up('Cima'),
  down('Baixo'),
  left('Esquerda'),
  right('Direita'),
  on('Ligado'),
  off('Desligado');

  final String display;
  const CommandLabel(this.display);
}
