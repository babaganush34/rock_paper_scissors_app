enum Items {
  rock(name: 'rock', imagePath: 'assets/images/rock.jpg'),
  paper(name: 'paper', imagePath: 'assets/images/paper.jpg'),
  scissors(name: 'scissors', imagePath: 'assets/images/scissors.jpg');

  const Items({required this.name, required this.imagePath});

  final String name;
  final String imagePath;
}
