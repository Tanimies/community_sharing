import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';
import 'screens/login_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/donate_screen.dart';
import 'screens/activity_screen.dart';
import 'screens/profile_screen.dart';

void main(){runApp(const CommunityShelfApp());}
class CommunityShelfApp extends StatelessWidget{const CommunityShelfApp({super.key});@override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false,home:const RootScreen());}
class RootScreen extends StatefulWidget{const RootScreen({super.key});@override State<RootScreen> createState()=>_RootScreenState();}
class _RootScreenState extends State<RootScreen>{
String? user; bool loading=true;
@override void initState(){super.initState();_load();}
Future<void> _load() async{final p=await SharedPreferences.getInstance(); setState((){user=p.getString('loggedUser'); loading=false;});}
Future<void> _login(String u) async{final p=await SharedPreferences.getInstance(); await p.setString('loggedUser',u); setState(()=>user=u);}
Future<void> _logout() async{final p=await SharedPreferences.getInstance(); await p.remove('loggedUser'); setState(()=>user=null);}
@override Widget build(BuildContext c){if(loading)return const Scaffold(body:Center(child:CircularProgressIndicator())); if(user==null)return LoginScreen(onLogin:_login); return MainNavigationFrame(username:user!,onLogout:_logout);}
}
class MainNavigationFrame extends StatefulWidget{final String username; final VoidCallback onLogout; const MainNavigationFrame({super.key,required this.username,required this.onLogout}); @override State<MainNavigationFrame> createState()=>_M();}
class _M extends State<MainNavigationFrame>{
int idx=0; List<Item> items=[]; List<RequestItem> requests=[]; List<Message> messages=[]; late UserProfile currentUser;
@override void initState(){super.initState(); currentUser=UserProfile(id:widget.username,name:widget.username,contact:'',role:'both',points:0,location:''); load();}
Future<void> load() async{final p=await SharedPreferences.getInstance();
final i=p.getString('items'); if(i!=null) items=(jsonDecode(i) as List).map((e)=>Item.fromJson(Map<String,dynamic>.from(e))).toList();
final r=p.getString('requests'); if(r!=null) requests=(jsonDecode(r) as List).map((e)=>RequestItemJson.fromJson(Map<String,dynamic>.from(e))).toList();
final m=p.getString('messages'); if(m!=null) messages=(jsonDecode(m) as List).map((e)=>MessageJson.fromJson(Map<String,dynamic>.from(e))).toList();
setState((){});}
Future<void> save() async{final p=await SharedPreferences.getInstance(); await p.setString('items',jsonEncode(items.map((e)=>e.toJson()).toList())); await p.setString('requests',jsonEncode(requests.map((e)=>e.toJson()).toList())); await p.setString('messages',jsonEncode(messages.map((e)=>e.toJson()).toList()));}
void addItem(String n,ItemCategory c,String con,String d,String loc){setState(()=>items.insert(0,Item(id:DateTime.now().millisecondsSinceEpoch.toString(),name:n,category:c,description:d,condition:con,donorId:currentUser.id,donorName:currentUser.name,donorContact:'',location:loc,datePosted:DateTime.now().toString(),status:'available'))); save();}
void delItem(String id){setState(()=>items.removeWhere((e)=>e.id==id)); save();}
void req(String itemId,String msg,String name,String contact){final item=items.firstWhere((e)=>e.id==itemId); setState(()=>requests.insert(0,RequestItem(id:DateTime.now().millisecondsSinceEpoch.toString(),itemId:item.id,itemName:item.name,itemCategory:item.category,donorId:item.donorId,donorName:item.donorName,receiverId:currentUser.id,receiverName:name,receiverContact:contact,message:msg,status:'pending',dateRequested:DateTime.now().toString()))); save();}
void appr(String id,String ins){for(var r in requests){if(r.id==id){r.status='approved';r.pickupInstructions=ins;}} setState((){}); save();}
void dec(String id){for(var r in requests){if(r.id==id){r.status='declined';}} setState((){}); save();}
void send(String rid,String txt){messages.add(Message(id:DateTime.now().toString(),requestId:rid,senderId:currentUser.id,text:txt,timestamp:TimeOfDay.now().format(context))); setState((){}); save();}
@override Widget build(BuildContext c){final screens=[ExploreScreen(items:items,currentUser:currentUser,onRequestClaim:req),DonateScreen(myItems:items.where((e)=>e.donorId==currentUser.id).toList(),currentUser:currentUser,onPublishDonation:addItem,onDeleteItem:delItem),ActivityScreen(incomingRequests:requests.where((e)=>e.donorId==currentUser.id).toList(),outboundRequests:requests.where((e)=>e.receiverId==currentUser.id).toList(),messages:messages,currentUser:currentUser,onApproveRequest:appr,onDeclineRequest:dec,onSendMessage:send),ProfileScreen(currentUser:currentUser,donatedCount:items.where((e)=>e.donorId==currentUser.id).length,claimedCount:requests.where((e)=>e.receiverId==currentUser.id&&e.status=='approved').length)];
return Scaffold(appBar:AppBar(title:Text('Welcome ${widget.username}'),actions:[IconButton(onPressed:widget.onLogout,icon:const Icon(Icons.logout))]),body:screens[idx],bottomNavigationBar:NavigationBar(selectedIndex:idx,onDestinationSelected:(i)=>setState(()=>idx=i),destinations:const [NavigationDestination(icon:Icon(Icons.explore_outlined),label:'Explore'),NavigationDestination(icon:Icon(Icons.favorite_outline),label:'Donate'),NavigationDestination(icon:Icon(Icons.forum_outlined),label:'Activity'),NavigationDestination(icon:Icon(Icons.person_outline),label:'Profile')]));}
}
