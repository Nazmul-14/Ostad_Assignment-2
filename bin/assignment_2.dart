//absturcts class start..
abstract class Animal{
  String _name;
  Animal(this._name);
  makeSound();
  String getName(){
    return _name;
  }
}
//abstruct class end..

//Lion class start..
class Lion extends Animal{
  double _maneSize;
  Lion(this._maneSize,super._name);

  setmanesize(double manevalue){
    if(manevalue<0){
      throw Exception("Error: Mane size cannot be negative..");
    } else if (manevalue>100){
      throw Exception("Error: Mane size too large..");
    }else{
      _maneSize=manevalue;
    }
  }
  double getmaneSize(){
    return _maneSize;
  }
  makeSound(){
    print('Lion Sound: roar');
  }
}
//Lion class end..

//Elephant class strat....
class Elephant extends Animal{
  int _trunkLength;
  Elephant(this._trunkLength,super._name);

  settruklength(int trunkvalue){
    if(trunkvalue<0){
      throw Exception("Error: Trunk length cannot be negative..");
    }else if(trunkvalue>8){
      throw Exception("Error: Unrealistic huge length..");
    }
    else{
      _trunkLength=trunkvalue;
    }
  }

  int gettrunklength(){
    return _trunkLength;
  }
  makeSound(){
    print('Elephant Sound: trumpet');
  }
}
//Elephant class strat....


//Parrot class start..
class Parrot extends Animal{
  int _vocabularySize;
  Parrot(this._vocabularySize,super._name);

  setvocab(int vocabvalue){
    if(vocabvalue>0){
      _vocabularySize=vocabvalue;
    }
    else{
      throw Exception("Error: vocabularySize for Parrot cannot be negative...");
    }
  }

  int getvocab(){
    return _vocabularySize;
  }
  makeSound(){
    print('Parrot Sound: hello');
  }
}
//Parrot class end..


//main class start..
main (){
  List<Animal> Zoo=[];

  Zoo.add(Lion(30.6, "Leo"));
  Zoo.add(Elephant(6, "Mary"));
  Zoo.add(Parrot(5, "Mithu"));

  for(var animal in Zoo){
    print('Animal: ${animal.getName()}');
    if(animal is Lion){
      try {
        animal.setmanesize(-40.0);
      } catch(e) {
        print(e);
      }
      print('Mane size: ${animal.getmaneSize()} ft');
    }
    else if(animal is Elephant){
      try{
        animal.settruklength(20);
      }catch(e){
        print(e);
      }
      print('Trunk length: ${animal.gettrunklength()} ft');
    }
    else if(animal is Parrot){
      try{
        animal.setvocab(100);
      }catch(e){
        print(e);
      }
      print('Vocabulary size: ${animal.getvocab()} words');
    }

    animal.makeSound();
    print('');
  }
}