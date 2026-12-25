_root.clearField();
_root.mcBall._visible = false;
_root.createText(_root.numKick,_root.numDone);
var count = 0;
var i = 0;
while(i < 18)
{
   count += _root.arrPoint[i];
   i++;
}
_root.setTable();
_root.mcPresent._visible = true;
_root.finalScore = 180 - count;
if(count <= 48)
{
   _root.mcPresent.Result.txtResultWin = " YOU ARE UNDER PAR.";
}
else
{
   _root.mcPresent.Result.txtResultWin = " YOU DID NOT BEAT PAR.";
}
_root.mcPresent.Result.txtResult = "";
_root.mcPresent.Over._visible = true;
Mouse.show();
var i = 0;
stop();
var testXML = new XML();
trace("points" + _root.finalScore);
testXML.load(gameEndSubmitUrl + "?params=" + TEAEncrypt("freePlayID=" + freeplayid + "&score=" + _root.finalScore + "&timeStamp=" + timeStamp,tKey));
