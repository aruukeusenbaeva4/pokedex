import 'package:flutter/material.dart';
import 'package:pokedex/pokemon_model.dart';

class PokemonDetail extends StatelessWidget {
  final PokemonModel model;

  const PokemonDetail({super.key, required this.model});

  String formatNumber(int n) => n.toString().padLeft(3, '0');

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: model.color,
        body: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(
                Icons.catching_pokemon,
                color: Colors.white.withOpacity(0.2),
                size: 300,
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 600,
                margin: const EdgeInsets.all(6),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 90),


                      Center(child: _TypeChips(types: model.types, color: model.color)),

                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          'About',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: model.color,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      _AboutRow(pokemon: model),

                      const SizedBox(height: 14),

                      Text(
                        model.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 20),

                      _BaseStatsBlock(pokemon: model),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),

            Column(
              children: [
                const SizedBox(height: 16),
                _buildDetailToolBar(context),
                Center(
                  child: Image.network(
                    model.url,
                    height: 280,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row _buildDetailToolBar(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 16),
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, size: 30, color: Colors.white),
        ),
        const SizedBox(width: 6),
        Text(
          model.name,
          style: const TextStyle(
            fontSize: 26,
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Text(
          '#${formatNumber(model.number)}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}

class _TypeChips extends StatelessWidget {
  final List<String> types;
  final Color color;

  const _TypeChips({
    required this.types,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: types.map((t) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            t,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _AboutRow extends StatelessWidget {
  final PokemonModel pokemon;

  const _AboutRow({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AboutItem(
            title: 'Weight',
            value: '${pokemon.weight} kg',
          ),
        ),
        _divider(),
        Expanded(
          child: _AboutItem(
            title: 'Height',
            value: '${pokemon.height} m',
          ),
        ),
        _divider(),
        Expanded(
          child: _AboutItem(
            title: 'Move',
            value: pokemon.move,
          ),
        ),
      ],
    );
  }

  Widget _divider() => Container(
    width: 1,
    height: 44,
    color: Colors.black12,
  );
}

class _AboutItem extends StatelessWidget {
  final String title;
  final String value;

  const _AboutItem({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BaseStatsBlock extends StatelessWidget {
  final PokemonModel pokemon;
  final int maxStat;

  const _BaseStatsBlock({
    required this.pokemon,
    this.maxStat = 200,
  });

  @override
  Widget build(BuildContext context) {
    final entries = pokemon.baseStats.entries();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            'Base Stats',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: pokemon.color,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...entries.map(
              (e) => _StatBarRow(
            label: e.key,
            value: e.value,
            color: pokemon.color,
            max: maxStat,
          ),
        ),
      ],
    );
  }
}

class _StatBarRow extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final int max;

  const _StatBarRow({
    required this.label,
    required this.value,
    required this.color,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (value / max).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
          SizedBox(
            width: 34,
            child: Text(
              value.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.black12,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}