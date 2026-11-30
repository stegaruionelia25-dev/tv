import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter/services.dart';

void main() { WidgetsFlutterBinding.ensureInitialized(); runApp(const MaterialApp(debugShowCheckedModeBanner:false, themeMode:ThemeMode.dark, home:TvApp())); }
class TvApp extends StatefulWidget { const TvApp({super.key}); @override State<TvApp> createState()=>_TvAppState(); }
class _TvAppState extends State<TvApp> with WidgetsBindingObserver {
  static const home='https://extrawow.ro/';
  InAppWebViewController? web;
  bool failed=false, full=false;
  double progress=0;
  @override void initState(){super.initState();WidgetsBinding.instance.addObserver(this);}
  @override void dispose(){WidgetsBinding.instance.removeObserver(this);super.dispose();}
  @override void didChangeAppLifecycleState(AppLifecycleState state){if(state==AppLifecycleState.resumed && !full){web?.reload();}}
  Future<void> back() async {final w=web;if(w!=null && await w.canGoBack()){await w.goBack();}else{await w?.loadUrl(urlRequest:URLRequest(url:WebUri(home)));}}
  bool allowed(Uri u)=>u.scheme=='https' && (u.host=='extrawow.ro'||u.host=='www.extrawow.ro') && !u.path.startsWith('/adm') && u.queryParameters['p']!='admin';
  @override Widget build(BuildContext context)=>PopScope(canPop:false,onPopInvokedWithResult:(didPop,result){if(!didPop)back();},child:Scaffold(backgroundColor:const Color(0xff0b0d13),body:SafeArea(top:!full,bottom:!full,child:Column(children:[
    if(!full) SizedBox(height:44,child:Row(children:[IconButton(tooltip:'Înapoi',onPressed:back,icon:const Icon(Icons.arrow_back,color:Colors.white)),const Expanded(child:Text('HUIDU TV',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold))),IconButton(tooltip:'Acasă',onPressed:()=>web?.loadUrl(urlRequest:URLRequest(url:WebUri(home))),icon:const Icon(Icons.home_outlined,color:Colors.white)),IconButton(tooltip:'Reîncarcă',onPressed:()=>web?.reload(),icon:const Icon(Icons.refresh,color:Colors.white))])),
    if(progress<1 && !failed && !full) LinearProgressIndicator(value:progress,color:const Color(0xff9868ff)),
    Expanded(child:Stack(children:[InAppWebView(initialUrlRequest:URLRequest(url:WebUri(home)),initialSettings:InAppWebViewSettings(javaScriptEnabled:true,allowsInlineMediaPlayback:true,mediaPlaybackRequiresUserGesture:false,useShouldOverrideUrlLoading:true,applicationNameForUserAgent:'HuiduTVApp/1.0',supportMultipleWindows:false),onWebViewCreated:(c)=>web=c,shouldOverrideUrlLoading:(c,a) async {final u=a.request.url;if(a.isForMainFrame==false)return NavigationActionPolicy.ALLOW;return u!=null && allowed(u)?NavigationActionPolicy.ALLOW:NavigationActionPolicy.CANCEL;},onLoadStart:(c,u){if(mounted)setState(()=>failed=false);},onProgressChanged:(c,p){if(mounted)setState(()=>progress=p/100);},onReceivedError:(c,r,e){if(r.isForMainFrame==true && mounted)setState(()=>failed=true);},onEnterFullscreen:(c){if(mounted)setState(()=>full=true);SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);},onExitFullscreen:(c){if(mounted)setState(()=>full=false);SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);}),if(failed) Positioned.fill(child:ColoredBox(color:const Color(0xff0b0d13),child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[const Icon(Icons.wifi_off,color:Colors.white,size:44),const Text('Conexiunea cu extrawow.ro nu este disponibilă.',textAlign:TextAlign.center,style:TextStyle(color:Colors.white)),TextButton(onPressed:(){setState(()=>failed=false);web?.loadUrl(urlRequest:URLRequest(url:WebUri(home)));},child:const Text('Încearcă din nou'))]))))]))]))));
}
