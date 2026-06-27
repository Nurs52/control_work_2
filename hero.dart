import 'dart:math';

import 'game_character.dart';
import 'super_ability.dart';
import 'boss.dart';
import 'rpg_game.dart';

abstract class Hero extends GameCharacter {
  SuperAbility ability;
  Hero(super.name, super.health, super.damage, this.ability);

  void attack(Boss boss) {
    boss.health -= damage;
  }

  void applySuperPower(Boss boss, List<Hero> heroes);
}

class Gambler extends Hero {
  Gambler(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.gamblePower);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    
    int firstCube = (RpgGame.random.nextInt(6) + 1);
    int secondCube = (RpgGame.random.nextInt(6) + 1);

    if (firstCube == secondCube) {
      int productOfCubes = firstCube * secondCube;
      boss.health -= productOfCubes;
      print("The boss's health has been reduced to: $productOfCubes");
    } else {
      Hero randomHero = heroes[RpgGame.random.nextInt(heroes.length)];
      while (!randomHero.isAlive() || this == randomHero) {
        randomHero = heroes[RpgGame.random.nextInt(heroes.length)];
      }
      int sumOfCubes = firstCube + secondCube;
      randomHero.health -= sumOfCubes;
      print("The hero's life has been reduced to: $sumOfCubes ");
    }
  }
}

class Warrior extends Hero {
  Warrior(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.criticalDamage);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    int crit = damage * (RpgGame.random.nextInt(5) + 2); // 2,3,4,5,6
    boss.health -= crit;
    print('Warrior $name hits critically $crit');
  }
}

class Magic extends Hero {
  Magic(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.boost);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    // TODO: implement applySuperPower
  }
}

class Berserk extends Hero {
  int blockedDamage = 0;
  Berserk(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.blockAndRevert);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    boss.health -= blockedDamage;
    print('Berserk $name reverted $blockedDamage');
  }
}

class Medic extends Hero {
  int healPoints;
  Medic(String name, int health, int damage, this.healPoints)
    : super(name, health, damage, SuperAbility.heal);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    for (var hero in heroes) {
      if (hero.isAlive() && this != hero) {
        hero.health += healPoints;
      }
    }
  }
}
