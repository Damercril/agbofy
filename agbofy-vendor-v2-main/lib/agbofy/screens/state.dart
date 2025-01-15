part of '../agbofy.dart';

class _AgbofyStreamState<I> extends State<AgbofyStreamScreen<I>>{
  _AgbofyStreamState(){
    
  }
  late final Key key;
  late AgbofyStream<I> stream;
  @override
  @mustCallSuper
  void initState() {
    super.initState();
    stream = widget.initialStream;
    key = widget.key ?? UniqueKey();
  }

  @override
  void dispose() {
    super.dispose();
    widget.dispose();
    stream.close();
  }

  @override
  @protected
  @nonVirtual
  Widget build(BuildContext context){
    return ValueListenableBuilder(
      valueListenable: Agbofy.online,
      builder: (context, online, child) {
        if(!online) {
          return widget.offline(context) ?? const _Offline("Serveur indisponible");
        }
        return widget.layoutBuilder(context, stream.widget(
          initial: widget.values,
          builder:(context, value) {
            widget.values = value;
            return widget.build(context, value);
          }, 
          empty: (context,value){
            widget.values = null;
            return widget.empty(context, value) ?? const _Empty("Pas de resultats");
          },
          waiting: (context)=> widget.waiting(context) ?? const Center(child: SizedBox.square(dimension: 32,child: CircularProgressIndicator(),),),
          closed: (context,value)=> widget.closed(context, value) ?? const Center(child: SizedBox.square(dimension: 32,child: CircularProgressIndicator(),),),
          error: (context,error, trace)=> widget.error(context,error, trace) ?? _Error404((trace ?? error).toString()),
        ));
      },
    );
  }
}

