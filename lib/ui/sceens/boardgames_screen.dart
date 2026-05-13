import 'package:flutter/material.dart';
import 'package:ludoboardgames/ui/components/boardgame_list_card.dart';
import 'package:ludoboardgames/ui/components/games_publisher_card.dart';
import 'package:ludoboardgames/ui/components/ludo_top_app_bar.dart';
import 'package:ludoboardgames/ui/model/boardgame.dart';
import 'package:ludoboardgames/ui/model/game_publisher.dart';
import 'package:ludoboardgames/ui/repository/boardgame_repository.dart';
import 'package:ludoboardgames/ui/repository/games_publisher_repository.dart';

class BoardgamesScreen extends StatefulWidget {
  const BoardgamesScreen({super.key});

  @override
  State<BoardgamesScreen> createState() => _BoardgamesScreenState();
}

class _BoardgamesScreenState extends State<BoardgamesScreen> {
  late List<GamePublisher> gamesPublisherState;
  late List<BoardGame> boardGamesListState;

  @override
  void initState() {
    super.initState();

    gamesPublisherState = getAllGamesPublishers();
    boardGamesListState = getAllBoardGames();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LudoTopAppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications),
            tooltip: "Notificações",
          ),
        ],
      ),
      body: //,
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              SizedBox(
                height: 96,
                width: double.infinity,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final publisher = gamesPublisherState[index];
                    return GamesPublisherCard(gamePublisher: publisher,
                    onClick: (publisher) {
                      setState(() {
                        boardGamesListState = getBoardGameBy(publisher);
                      });
                    });
                  },
                  separatorBuilder: (_, _) => const SizedBox(width: 16),
                  itemCount: gamesPublisherState.length,
                ),
              ),
              const SizedBox(height: 24),

              Expanded(
                child: boardGamesListState.isEmpty
                    ? const Center(child: Text("Nenhum jogo encontrado!"))
                    : ListView.builder(
                        itemCount: boardGamesListState.length,
                        itemBuilder: (context, index) {
                          final game = boardGamesListState[index];
                          return BoardgameListCard(boardGame: game);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
