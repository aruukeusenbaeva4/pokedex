
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:pokedex/base_stats.dart';
import 'package:pokedex/pokemon_detail.dart';
import 'package:pokedex/pokemon_model.dart';

class PokedexScreen extends StatefulWidget {
  const PokedexScreen({super.key});

  @override
  State<PokedexScreen> createState() => _PokedexScreenState();

}

class _PokedexScreenState extends State<PokedexScreen> {
  final bulbaUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/detail/001.png';
  final charmaUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/004.png';
  final squirtleUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/007.png';
  final butterUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/012.png';
  final pikaUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/025.png';
  final gastUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/092.png';
  final dittoUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/132.png';
  final mewUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/151.png';
  final aronUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/304.png';

  late List<PokemonModel> listPokemon;

  
  @override
  void initState(){
    super.initState();
    listPokemon = [
      PokemonModel(
        name: 'Bulbasaur',
        number: 1,
        url: bulbaUrl,
        color: Colors.green,
        types: ['Grass', 'Poison'],
        description: 'There is a plant seed on its back right from the day this Pokemon is born. The seed slowly grows larger.',
        height: 0.7,
        weight: 6.9,
        move: " Chlorophyll Overgrow",
        baseStats: const BaseStats(
          hp:45,
          atk:49,
          def: 49,
          satk: 65,
          sdef: 65,
          spd: 45,
        ),
    ),
      PokemonModel(
         name: 'Charmander',
         number: 4,
         url: charmaUrl,
         color: Colors.orange,
         types: ['Fire'],
         description: 'It has a preference for hot things. When it rains, steam is said to spout from the tip of its tail.',
         height: 0.6,
         weight: 8.5,
         move: "Mega-Punch Fire-Punch",
         baseStats: const BaseStats(hp: 39, atk: 52, def: 43, satk: 60, sdef: 50, spd: 65),),
      PokemonModel(
    name: 'Squirtle',
    number: 7,
    url: squirtleUrl,
    color: Colors.blue,
    types: ['Water'],
    description: " When it retracts its long neck into shell, it squirts out water with vigorous force",
      height: 0.5,
      weight: 9.0,
      move: 'Torrent Rain-Dish',
      baseStats: const BaseStats(hp: 44, atk: 48, def: 65, satk: 50, sdef: 64, spd: 43),),

      PokemonModel(
          name: 'Butterfree',
          number: 12,
          url: butterUrl,
          color: Colors.green,
          types: ['Bug' , 'Flying'],
      description: 'In battle, it flaps its wings at great speed to release highly toxic dust into the air',
      height: 1.1,
      weight: 32.0,
      move: 'Compound-Eye Tinted-Lens',
      baseStats: const BaseStats(hp: 60, atk: 45, def: 50, satk: 90, sdef: 80, spd: 70),
      ),
      PokemonModel(
          name: 'Pikachu',
          number: 25,
          url: pikaUrl,
          color: Colors.yellow,
        types: ['Electric'],
        description: 'Pikachu that can generate powerful electricity have cheek sacs that are extra soft and super stretchy.',
        height: 0.4,
        weight: 6.0,
        move: 'Mega-Punch Pay-Day',
        baseStats: const BaseStats(hp: 35, atk: 55, def: 40, satk: 50, sdef: 50, spd: 90),),
      PokemonModel(
          name: 'Gastly',
          number: 92,
          url: gastUrl,
          color: Colors.purple,
        types: ['Ghost', 'Type'],
        height: 1.3,
        weight: 0.1,
        move: 'Levitate',
        description:
        'Born from gases, anyone would faint if engulfed by its gaseous body.',
        baseStats: const BaseStats(
          hp: 30,
          atk: 35,
          def: 30,
          satk: 100,
          sdef: 35,
          spd: 80,
        ),
      ),
      PokemonModel(
          name: 'Ditto',
          number: 132,
          url: dittoUrl,
          color: Colors.grey,
    types: ['Normal'],
    description: 'It can reconstitute its entire cellular structure to change into what it sees, but it returns to normal when it relaxes.',
    height: 0.3,
    weight: 4.0,
    move: 'Limber Imposter',
    baseStats: const BaseStats(hp: 48, atk: 48, def: 48, satk: 48, sdef: 48, spd: 48),
    ),
      PokemonModel(name: 'Mew',
          number: 152,
          url: mewUrl,
          color: Colors.pink,
        types: ['Psychic'],
        height: 0.4,
        weight: 4.0,
        move: 'Synchronize',
        description:
        'When viewed through a microscope, this Pokémon’s short, fine, delicate hair can be seen.',
        baseStats: const BaseStats(
          hp: 100,
          atk: 100,
          def: 100,
          satk: 100,
          sdef: 100,
          spd: 100,
        ),
      ),
      PokemonModel(name: 'Aron',
          number: 304,
          url: aronUrl,
          color: Colors.blueGrey,
        types: ['Steel', 'Rock'],
        description: 'It eats iron ore - and sometimes railroad tracks - to build up the steel armor that protects its body.',
        height: 0.4,
        weight: 60.0,
        move: 'Sturdy Rock-Head',
        baseStats: const BaseStats(hp: 50, atk: 70, def: 100, satk: 40, sdef: 40, spd: 30),
      ),

    ];

  }
  @override
    Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
            buildToolbar(),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.8,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
              shrinkWrap: true,
              itemBuilder: (context, index){
                  final item = listPokemon[index];
                  return pokemon(context, item);
            },
                itemCount: listPokemon.length,
              ),
            ),
          ],
        ),
      ),));
  }

  Widget pokemon(BuildContext context, PokemonModel model) {
    return GestureDetector(
      onTap: (){
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => PokemonDetail(model: model),
          ),
        );
      },
      child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: model.color, width: 2),
                borderRadius: BorderRadius.circular(8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                Text('#${model.number}', style: TextStyle(fontSize: 12, color: model.color),),
                Center(child: Image.network(model.url, height: 60, width: 60,)),
                Spacer(),
                Container(
                  width: MediaQuery.of(context).size.width,
                  color: model.color,
                  child: Text(model.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.white),),
                )
              ],),
            ),
    );
  }
  Row buildToolbar() {
    return Row(children: [
            Icon(Icons.catching_pokemon,
            size: 50,),
            SizedBox(width: 16),
            Text('Pokedex', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800,)),
            Spacer(),
            Icon(Icons.arrow_downward_outlined, size: 50,)
          ],);
  }
}
