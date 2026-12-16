import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() { WidgetsFlutterBinding.ensureInitialized(); runApp(const ViraApp()); }

const featureNames = <String>[
  'AI Chat','Voice Input','Text to Speech','Hindi Support','English Support','Hinglish Support',
  'Personal Memory','PDF Upload','Document Search','AI Summaries','OCR','Quiz Generator',
  'Flashcards','Knowledge Graph','Voice Notes','Reminders','User Authentication','Cloud Sync',
  'Smart Provider Manager','Zero-Paid Mode','Offline Mode','Chat History','Conversation Search',
  'Bookmarks','Notes','Task Manager','Daily Planner','Study Assistant','Code Assistant',
  'Translation','Writing Assistant','Web Search','File Organizer','Privacy Controls',
  'JARVIS Dashboard','Voice Authentication'
];
const localTools = <String>{'Personal Memory','Notes','Task Manager','Daily Planner','Bookmarks','Chat History'};
const aiModes = <String>{'AI Chat','AI Summaries','Quiz Generator','Flashcards','Study Assistant','Code Assistant','Translation','Writing Assistant'};

class ViraApp extends StatelessWidget {
  const ViraApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title:'VIRA AI',debugShowCheckedModeBanner:false,
    theme:ThemeData.dark(useMaterial3:true).copyWith(scaffoldBackgroundColor:const Color(0xFF080B13),
      colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xFFE53935),brightness:Brightness.dark)),
    home:const HomeScreen());
}

class HomeScreen extends StatefulWidget { const HomeScreen({super.key}); @override State<HomeScreen> createState()=>_HomeScreenState(); }
class _HomeScreenState extends State<HomeScreen> {
  final search=TextEditingController(); String filter='';
  @override void dispose(){search.dispose();super.dispose();}
  @override Widget build(BuildContext context){
    final visible=featureNames.where((f)=>f.toLowerCase().contains(filter.toLowerCase())).toList();
    return Scaffold(appBar:AppBar(title:const Text('VIRA AI  •  CONTROL CENTER'),backgroundColor:Colors.transparent,
      actions:[IconButton(tooltip:'Settings',onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const SettingsScreen())),icon:const Icon(Icons.settings))]),
      body:SafeArea(child:Column(children:[
        const SizedBox(height:12),const Icon(Icons.smart_toy_outlined,color:Colors.redAccent,size:72),
        const Text('V I R A',style:TextStyle(fontSize:30,fontWeight:FontWeight.w700,letterSpacing:8)),
        const Text('36 MODULES • LOCAL-FIRST PROTOTYPE',style:TextStyle(color:Colors.white60,fontSize:11)),
        Padding(padding:const EdgeInsets.all(16),child:TextField(controller:search,onChanged:(v)=>setState(()=>filter=v),
          decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search modules',border:OutlineInputBorder()))),
        Expanded(child:GridView.builder(padding:const EdgeInsets.symmetric(horizontal:12,vertical:4),
          gridDelegate:const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent:230,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.5),
          itemCount:visible.length,itemBuilder:(ctx,i){final f=visible[i]; final usable=localTools.contains(f)||aiModes.contains(f)||f=='JARVIS Dashboard';
            return Card(color:const Color(0xFF171B28),child:InkWell(borderRadius:BorderRadius.circular(12),
              onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ModuleScreen(name:f))),
              child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,
                mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Icon(usable?Icons.bolt:Icons.construction_outlined,color:usable?Colors.redAccent:Colors.white54),
                Text(f,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.bold)),
                Text(usable?'PROTOTYPE':'PLANNED',style:TextStyle(fontSize:10,color:usable?Colors.orangeAccent:Colors.white54))]))));}))
      ])));
  }
}

class SettingsScreen extends StatefulWidget { const SettingsScreen({super.key}); @override State<SettingsScreen> createState()=>_SettingsScreenState(); }
class _SettingsScreenState extends State<SettingsScreen>{
  final url=TextEditingController(); final model=TextEditingController();
  @override void initState(){super.initState();_load();}
  Future<void> _load() async {final p=await SharedPreferences.getInstance();if(!mounted)return;
    setState(() {url.text=p.getString('ollama_url')??'http://10.0.2.2:11434';model.text=p.getString('ollama_model')??'qwen2.5:3b';});}
  @override void dispose(){url.dispose();model.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('AI Provider Settings')),
    body:Padding(padding:const EdgeInsets.all(18),child:Column(children:[
      TextField(controller:url,decoration:const InputDecoration(labelText:'Ollama base URL')),
      TextField(controller:model,decoration:const InputDecoration(labelText:'Installed model name')),
      const SizedBox(height:20),FilledButton(onPressed:() async {final p=await SharedPreferences.getInstance();await p.setString('ollama_url',url.text.trim());await p.setString('ollama_model',model.text.trim());if(context.mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Saved')));},child:const Text('Save')),
      const Text('Android emulator: 10.0.2.2 • Windows desktop: localhost • Physical phone: PC LAN IP',style:TextStyle(color:Colors.white60))])));
}

class ModuleScreen extends StatefulWidget {final String name; const ModuleScreen({super.key,required this.name}); @override State<ModuleScreen> createState()=>_ModuleScreenState();}
class _ModuleScreenState extends State<ModuleScreen>{
 final input=TextEditingController(); final question=TextEditingController(); final scroll=ScrollController();
 List<String> items=[]; List<Map<String,String>> messages=[]; bool busy=false;
 @override void initState(){super.initState();_load();}
 String get key=>'module_${widget.name}';
 Future<void> _load() async {final p=await SharedPreferences.getInstance();if(!mounted)return;
  setState(() {items=p.getStringList(key)??[]; final raw=p.getString('chat_${widget.name}');
   if(raw!=null){try{messages=(jsonDecode(raw) as List).map((e)=>Map<String,String>.from(e as Map)).toList();}catch(_){messages=[];}}});}
 Future<void> _addItem() async {final v=input.text.trim();if(v.isEmpty)return;setState(()=>items.insert(0,v));input.clear();final p=await SharedPreferences.getInstance();await p.setStringList(key,items);}
 Future<void> _ask() async {final q=question.text.trim();if(q.isEmpty||busy)return;question.clear();setState(() {busy=true;messages.add({'role':'user','content':q});});
  try{final p=await SharedPreferences.getInstance();final base=(p.getString('ollama_url')??'http://10.0.2.2:11434').replaceAll(RegExp(r'/$'),'');
   final model=p.getString('ollama_model')??'qwen2.5:3b';
   final res=await http.post(Uri.parse('$base/api/chat'),headers:{'Content-Type':'application/json'},body:jsonEncode({'model':model,'stream':false,'messages':[
    {'role':'system','content':'You are VIRA, a helpful multilingual assistant. Current mode: ${widget.name}. Be accurate and concise.'},...messages]})).timeout(const Duration(seconds:120));
   if(res.statusCode!=200)throw Exception('HTTP ${res.statusCode}: ${res.body}');
   final obj=jsonDecode(res.body) as Map<String,dynamic>;
   final answer=(obj['message'] as Map<String,dynamic>)['content']?.toString()??'(empty reply)';
   if(mounted)setState(()=>messages.add({'role':'assistant','content':answer}));
  }catch(e){if(mounted)setState(()=>messages.add({'role':'error','content':'Ollama unavailable: $e\nCheck Settings, model and network.'}));}
  finally{final p=await SharedPreferences.getInstance();await p.setString('chat_${widget.name}',jsonEncode(messages));if(mounted)setState(()=>busy=false);}
 }
 @override void dispose(){input.dispose();question.dispose();scroll.dispose();super.dispose();}
 @override Widget build(BuildContext context){final f=widget.name;final isLocal=localTools.contains(f);final isAI=aiModes.contains(f);
  return Scaffold(appBar:AppBar(title:Text(f)),body:Padding(padding:const EdgeInsets.all(16),child:
   isLocal?Column(children:[TextField(controller:input,onSubmitted:(_)=>_addItem(),decoration:InputDecoration(labelText:'Add $f entry',suffixIcon:IconButton(icon:const Icon(Icons.add),onPressed:_addItem))),
    const SizedBox(height:12),Expanded(child:ListView.builder(itemCount:items.length,itemBuilder:(ctx,i)=>Card(child:ListTile(title:Text(items[i]),trailing:IconButton(icon:const Icon(Icons.delete_outline),onPressed:()async{setState(()=>items.removeAt(i));final p=await SharedPreferences.getInstance();await p.setStringList(key,items);}))))]):
   isAI?Column(children:[const Text('Local Ollama • configure model in Settings',style:TextStyle(color:Colors.white60)),
    Expanded(child:ListView.builder(controller:scroll,itemCount:messages.length,itemBuilder:(ctx,i){final m=messages[i];return Card(color:m['role']=='user'?const Color(0xFF253044):const Color(0xFF171B28),child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(m['role']!.toUpperCase(),style:const TextStyle(color:Colors.redAccent,fontSize:11)),const SizedBox(height:5),SelectableText(m['content']??'')])));})),
    if(busy)const LinearProgressIndicator(),Row(children:[Expanded(child:TextField(controller:question,minLines:1,maxLines:4,onSubmitted:(_)=>_ask(),decoration:const InputDecoration(hintText:'Ask VIRA…'))),IconButton(onPressed:busy?null:_ask,icon:const Icon(Icons.send))])]):
   Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(f=='JARVIS Dashboard'?Icons.smart_toy_outlined:Icons.construction,size:70,color:Colors.redAccent),
    const SizedBox(height:18),Text(f,style:const TextStyle(fontSize:22)),const SizedBox(height:12),
    Text(f=='JARVIS Dashboard'?'Dashboard UI is active on Home.':'Module registered, but not implemented in this prototype.',textAlign:TextAlign.center,style:const TextStyle(color:Colors.white60))]))));
 }
}
