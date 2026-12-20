import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void main()=>runApp(const MaterialApp(home:Home(),debugShowCheckedModeBanner:false));
class Home extends StatefulWidget{const Home({super.key});@override State<Home> createState()=>_S();}
class _S extends State<Home>{
String pass='',result='Kanda buto ukore password',calc='';
final input=TextEditingController(),a=TextEditingController(),b=TextEditingController(),note=TextEditingController();
List<String> notes=[];
final love=[
'Wowe uri umutima wanjye.','Ndagukunda buri munsi kurushaho.','Uri impamvu y\'inseko yanjye.',
'May you never again get attached to anyone who isn\'t for you. Amen ♡',
'It\'s emotions that bind souls... no rules, no Time, no Distance ♡',
'"Painful but true" if you overlove someone, you get overhurt in return!',
'Nikihe kintu uhora ukumbura kuri Ex wawe 💔',
'dear brain, please stop overthinking I\'m tired.',
'"The pain" that has reached my soul is beyond forgiveness',
'Dear 2027 I\'m ready for everything I once prayed for.',
'I just ask God to give me so much work, success and happiness in 2027',
'Baby take my hand and let\'s just finished this life Together ♡',
'Nta wundi nshaka uretse wowe.','Uri inzozi zanjye zibaye ukuri.',
'Ndagukunda kurusha amagambo.','Uri umucyo w\'ubuzima bwanjye.',
'Buri gihe nzaba ndi iruhande rwawe.','Urukundo rwanjye ntirugira iherezo.'];
void gen(){const c='ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789#%\$@!';final r=Random.secure();setState((){pass=List.generate(16,(_)=>c[r.nextInt(c.length)]).join();result=pass;});}
void check(){final p=input.text;int s=0;if(p.length>=8)s++;if(p.length>=12)s++;if(RegExp(r'[A-Z]').hasMatch(p))s++;if(RegExp(r'[0-9]').hasMatch(p))s++;if(RegExp(r'[^A-Za-z0-9]').hasMatch(p))s++;setState(()=>result=s<=2?'⚠️ Password yawe ni nke':s<=4?'👍 Password yawe ni nziza':'🔥 Password yawe ikomeye cyane!');}
void doCalc(String op){final x=double.tryParse(a.text)??0,y=double.tryParse(b.text)??0;double v=op=='+'?x+y:op=='-'?x-y:op=='x'?x*y:(y==0?0:x/y);setState(()=>calc='$x $op $y = $v');}
Widget btn(String t,VoidCallback f)=>Padding(padding:const EdgeInsets.symmetric(vertical:5),child:ElevatedButton(onPressed:f,child:Text(t)));
@override Widget build(BuildContext context){return Scaffold(backgroundColor:const Color(0xFF0B1026),
appBar:AppBar(title:const Text('👑 MUCHAD BY MUCHAD'),backgroundColor:Colors.deepPurple),
body:SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
Text(result,textAlign:TextAlign.center,style:const TextStyle(color:Colors.white,fontSize:20)),const SizedBox(height:15),
btn('🔑 Kora Password Nshya',gen),
btn('📋 Copy Password',(){if(pass.isNotEmpty){Clipboard.setData(ClipboardData(text:pass));ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('✅ Password yakopwe!')));}}),
TextField(controller:input,style:const TextStyle(color:Colors.white),decoration:const InputDecoration(hintText:'Andika password yawe',hintStyle:TextStyle(color:Colors.white54))),
btn('🛡️ Reba Imbaraga za Password',check),
btn('❤️ Amagambo ya MUCHAD',()=>setState(()=>result=love[Random().nextInt(love.length)])),
const Divider(color:Colors.white54,height:40),
const Text('🧮 Calculator',style:TextStyle(color:Colors.white,fontSize:20)),
Row(children:[Expanded(child:TextField(controller:a,keyboardType:TextInputType.number,style:const TextStyle(color:Colors.white))),const SizedBox(width:10),Expanded(child:TextField(controller:b,keyboardType:TextInputType.number,style:const TextStyle(color:Colors.white)))]),
Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[for(var op in ['+','-','x','÷'])ElevatedButton(onPressed:()=>doCalc(op),child:Text(op))]),
Text(calc,textAlign:TextAlign.center,style:const TextStyle(color:Colors.amber,fontSize:20)),
const Divider(color:Colors.white54,height:40),
const Text('📝 Notes Zanjye',style:TextStyle(color:Colors.white,fontSize:20)),
TextField(controller:note,style:const TextStyle(color:Colors.white),decoration:const InputDecoration(hintText:'Andika note...',hintStyle:TextStyle(color:Colors.white54))),
btn('💾 Bika Note',()=>setState((){if(note.text.isNotEmpty){notes.add(note.text);note.clear();}})),
for(var n in notes)ListTile(title:Text(n,style:const TextStyle(color:Colors.white)),leading:const Text('📌')),
]))));}}
