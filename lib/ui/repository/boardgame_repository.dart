import 'package:ludoboardgames/ui/model/boardgame.dart';
import 'package:ludoboardgames/ui/model/game_publisher.dart';
import 'package:ludoboardgames/ui/repository/games_publisher_repository.dart';

List<BoardGame> getAllBoardGames() {
  return [
    BoardGame(title: "Azul", gamesPublisher: [asmodee]),
    BoardGame(title: "Ticket To Ride", gamesPublisher: [asmodee]),
    BoardGame(title: "Quem Foi?", gamesPublisher: [paperGames]),
  ];
}

List<BoardGame> getBoardGameBy(GamePublisher gamePublisher) {
  return getAllBoardGames()
      .where((boardGame) => boardGame.gamesPublisher.contains(gamePublisher))
      .toList();
}
