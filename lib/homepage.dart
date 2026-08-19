import 'package:cubit/IconButton.dart';
import 'package:cubit/bloc/counter/counter_bloc.dart';
import 'package:cubit/button.dart';
import 'package:cubit/cubit/auth/authCubit.dart';
import 'package:cubit/cubit/auth/authState.dart';
import 'package:cubit/cubit/counter/counterCubit.dart';
import 'package:cubit/cubit/counter/counterState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late CounterBloc counterBloc;

  @override
  void initState() {
    super.initState();
    counterBloc = context.read<CounterBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(textAlign: TextAlign.center,"Counter App",style: TextStyle(color: Colors.white,fontSize: 34),),
      ),

      body: BlocBuilder<CounterBloc,CounterState>(
          builder: (context,state){
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('${state.count}',style: TextStyle(fontSize: 34),),
                SizedBox(height: 5,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: (){
                counterBloc.add(CounterIncrementEvent());
              }, child: Text("Increment")),
              ElevatedButton(onPressed: (){
                counterBloc.add(CounterDecrementEvent());
              }, child: Text("Decrement")),
              ElevatedButton(onPressed: (){
                counterBloc.add(CounterResetEvent());
              }, child: Text("Reset"))
            ],
          )
              ],

            );
          }

      ),
    );
  }
}

//BlocBuilder<CounterCubit,Counterstate>(
//           builder: (context,state){
//             return Center(
//                 child: Stack(
// 
//               children: [
//                 Container(
//                   width: double.infinity,
//                   color: Colors.blue,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text('${context.read<CounterCubit>().count}',style: TextStyle(fontSize: 30),),
// 
//                     ],
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 25,
//                   right: 20,
//                   child: Container(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       crossAxisAlignment: CrossAxisAlignment.end,
// 
//                       children: [
//                         AppIconsButton(
//                           icon: const Icon(Icons.add),
//                           onPressed: (){
//                             context.read<CounterCubit>().increment();
//                           },
//                         ),
//                         SizedBox(height: 13,),
//                         AppIconsButton(
//                           icon: const Icon(Icons.exposure_minus_1),
//                           onPressed: (){
//                             context.read<CounterCubit>().decrement();
//                            },
//                          )
//                        ],
//                      ),
//                   ),
//                 )
//               ],
// 
//             )
//             );
//           },
//       )





















//BlocConsumer<AuthCubit, AuthState>(
//         builder: (context, state) {
//           if (state is AuthLoadingState) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//           }
//
//           return const Center(
//             child: Text("Ready to Login"),
//           );
//         },
//
//         listener: (context, state) {
//           if (state is AuthFailureState) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(state.msg),
//               ),
//             );
//           }
//
//           if (state is AuthSuccessState) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(
//                 content: Text("Successfully login..."),
//               ),
//             );
//           }
//         },
//       )



// BlocBuilder<AuthCubit,AuthState>(
// builder: (context,State){
// if(State is AuthLoadingState){
// return CircularProgressIndicator();
// }
// if(State is AuthSuccessState){
// return Text("Succsessfully Login");
// }
// return Text("Ready to login...");
// },
// )
