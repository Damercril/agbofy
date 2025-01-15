part of '../agbofy.dart';
const _kDefaultPadding = 16.0;
const _kTextStyle = TextStyle(
  letterSpacing: 1,
  fontWeight: FontWeight.w500,
  shadows: [
            Shadow(
                 blurRadius:2.0,  // shadow blur
                  color: Colors.black26, // shadow color
                  offset: Offset(0,0), // how much shadow will be shown
            ),
        ],
);
final _kTitleTextStyle = _kTextStyle.copyWith(
  color: Colors.black,
  fontSize: 25,
);

final _kSubtitleTextStyle = _kTextStyle.copyWith(
  color: Colors.black38,
  fontSize: 16,
);

abstract class _Error extends StatelessWidget {
  final String message;
  abstract final String title;
  abstract final String uri;
  const _Error(this.message,{super.key});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Center(
          child: Container(
            key: key,
            height: 350,
            width: 300,
            alignment: Alignment.center,
            constraints: const BoxConstraints(
              minHeight: 350,
              minWidth: 300,
              maxHeight: 350,
              maxWidth: 300,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                width: 3,
                color: _kSubtitleTextStyle.color!
              ),
              image: DecorationImage(
                image: MemoryImage(base64Decode(
                  uri
                )),
                fit: BoxFit.fitWidth,
                alignment: Alignment.center
              )
            ),
            child: Stack(
              children: [
                Positioned(
                  bottom: 70,
                  left: 30,
                  child: Text(
                    title,
                    style: _kTitleTextStyle,
                  ),
                ),
                Positioned(
                  bottom: 50,
                  left: 30,
                  child: Text(
                    message,
                    style: _kSubtitleTextStyle,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}