function checkLoaded()
{
   if(paramXML.loaded)
   {
      componentsInit();
      clearInterval(intID);
   }
}
stop();
var intID;
if(paramXML.loaded)
{
   componentsInit();
   destributeComponentDepths();
   this._visible = true;
   soundsInit();
}
else
{
   intID = setInterval(checkLoaded, 400);
}
btnGenerate._visible = true;
_parent.gameStart(true);
gameStarted = true;
gameInit();
scenarioInit();
setTimeout(this, "assignMission", random(10) * 10000 + 8000);
startFranticLights();
setTimeout(stopFranticLights, 2000);
setTimeout(pushBall, 2000);
