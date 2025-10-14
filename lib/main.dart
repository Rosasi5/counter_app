import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'offset.dart';

/*
void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(
        child: CustomOffsetDemo(),
      ),
    ),
  ));
}
*/



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return ChangeNotifierProvider(
        create: (context) => CounterProvider(),
      child: MaterialApp(
        home: CounterHomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

//create the ChangeNotifier Provider
class CounterProvider with ChangeNotifier{
  late int _count = 0;

  get count => _count;//public getter for count

  void increment(){
    _count++;
    notifyListeners();//notifies listeners that the value has changed
  }

  void decrement(){
    _count--;
    notifyListeners();//notifies listeners that the value has changed
  }
}

class CounterHomeScreen extends StatefulWidget{
  const CounterHomeScreen({super.key});//key is a unique identifier for the widget | super is a reference to the parent class

  State<CounterHomeScreen> createState() => _CounterHomeScreenState();
}

class _CounterHomeScreenState extends State<CounterHomeScreen>{
  final CounterProvider _counter = CounterProvider();//instance of provider

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            'State management using Provider - Counter Provider',
        ),
        centerTitle: true,
      ),
      body: CounterBody(
        counterNotifier: _counter,
      ),
    );
  }

}

class CounterBody extends StatelessWidget {
  const CounterBody({super.key, required this.counterNotifier});//pass the counterNotifier as a required argument
  final CounterProvider counterNotifier;//counterProvider is an instance of the CounterProvider class

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('Current Counter value: '),
          ListenableBuilder(//ListenableBuilder is a widget that listens to a Listenable object and rebuilds the widget when the value changes
              listenable: counterNotifier,//listenable is the object that is being listened to
              builder: (BuildContext context, Widget? child){
                return Text(
                  '${counterNotifier._count}',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              }
          ),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: counterNotifier.decrement,
                icon: Icon(Icons.remove),
                color: Colors.deepOrange
              ),

              SizedBox(width: 10,),

              IconButton(
                  onPressed: counterNotifier.increment,
                  icon: Icon(Icons.add),
                  color: Colors.deepOrange
              ),
            ],
          ),
        ]
      )
    );
  }
}










/*
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Counter',
      debugShowCheckedModeBanner: false,
      home: MyCounterHomeScreen(),
    );
  }
}

class MyCounterHomeScreen extends StatefulWidget{
  const MyCounterHomeScreen({super.key});

  //get child => null;//child widget

  @override
  State<MyCounterHomeScreen> createState() => _MyCounterHomeScreenState();
}

//create state
class _MyCounterHomeScreenState extends State<MyCounterHomeScreen>{
  //variable to store counter value
  int _counter = 0;

  //function to increment
  void increment (){
    setState(() {
      _counter++;
    });
  }

  //function to decrement
  void decrement (){
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context){
    return CounterProvider(
        counter: _counter,
        increment: increment,
        decrement: decrement,
        child: CounterScreen(),
    );
  }
}



//create InheritedWidget class
class CounterProvider extends InheritedWidget{

  final int counter;
  final VoidCallback increment;
  final VoidCallback decrement;

  const CounterProvider({
    Key? key,
    required this.counter,
    required this.increment,
    required this.decrement,
    required Widget child}
      ): super(key: key, child: child);

  static CounterProvider? of(BuildContext context) { //looks for the nearest instance of CounterProvider
    return context.dependOnInheritedWidgetOfExactType<CounterProvider>();
  }

  @override
  bool updateShouldNotify(CounterProvider oldWidget) {
    return oldWidget.counter != counter;//Compares the old and new counter values
  }
}

class CounterScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    final counterProvider = CounterProvider.of(context);//retrieves the CounterProvider instance from the context

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Counter: ${counterProvider!.counter}',//${counterProvider!.counter} is a string interpolation for the counter value
          style: TextStyle(
            color: Colors.black,
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: counterProvider.decrement,
            icon: Icon(Icons.remove),
            color: Colors.deepOrangeAccent,
          ),

          SizedBox(width: 20),

          IconButton(
            onPressed: counterProvider.increment,
            icon: Icon(Icons.add),
            color: Colors.deepOrange,
          )
        ],
      )
    );
  }
}

 */


