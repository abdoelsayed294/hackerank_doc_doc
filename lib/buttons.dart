import 'package:flutter/material.dart';

class Buttons extends StatelessWidget {
  const Buttons({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            MaterialButton(
              onPressed: () {},
              child: Text('Material Button'),
              onLongPress: () {
                print('Long Pressed');
              },
              ),
        
              IconButton(onPressed: () {}, icon: Icon(Icons.add)),
        
              Wrap(
                children: List.generate(15, (index) => Text('Item $index')),
              ),
        
              ElevatedButton(
                onPressed: () {}, 
                child: Text('Elevated Button')
                ),
        
                TextButton(onPressed: (){}, child: Text('TextButton')),

                OutlinedButton(onPressed: (){}, child: Text('Outlined Button'))
        
          ],
        ),
      )
    );
  }
}