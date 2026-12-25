function createSound(soundName, myVol, isMusic)
{
   if(isMusic)
   {
      sndController.musicController.createEmptyMovieClip(soundName, numSounds + 1);
      set(soundName, new Sound(eval("sndController.musicController." + soundName)));
   }
   else
   {
      sndController.soundController.createEmptyMovieClip(soundName, numSounds + 1);
      set(soundName, new Sound(eval("sndController.soundController." + soundName)));
   }
   eval(soundName).attachSound(soundName);
   eval(soundName).setVolume(myVol);
   soundsArray[numSounds] = eval(soundName);
   numSounds++;
}
function gamePause()
{
}
System.security.allowDomain("*");
var numSounds = 0;
var soundOnBln = true;
var musicOnBln = true;
var g_sndGlobalSound = new Sound(this);
var soundsArray = new Array();
sndController.musicController.removeMovieClip();
sndController.createEmptyMovieClip("musicController", 5);
var globalMusic = new Sound(sndController.musicController);
sndController.soundController.removeMovieClip();
sndController.createEmptyMovieClip("soundController", 10);
var globalSound = new Sound(sndController.soundController);
createSound("clickSound", 100, false);
createSound("overSound", 100, false);
createSound("musicSound", 20, false);
createSound("wrongSound", 100, false);
createSound("youWinSound", 100, false);
createSound("scisorsSnipSound", 100, false);
createSound("cutPaperSound", 100, false);
createSound("gameOverSound", 100, false);
createSound("roundOverSound", 100, false);
createSound("crossLineSound", 100, false);
createSound("pickup1Sound", 100, false);
createSound("pickup2Sound", 100, false);
createSound("dieSound", 100, false);
if(musicOnBln)
{
   g_fSetMusicOn();
}
else
{
   g_fSetMusicOff();
}
if(soundOnBln)
{
   g_fSetSoundOn();
}
else
{
   g_fSetSoundOff();
}
if(MyApp != null)
{
   delete MyApp;
   var MyApp;
}
else
{
   var MyApp;
}
MyApp = new ScissorsClasses.Main(this);
MyApp.init();
_parent.gameStart();
introHelpMsg.swapDepths(92223);
smbAnswer._visible = false;
rulesMc.swapDepths(MyApp.RulesDepth);
loadingMessageMc.swapDepths(LoadingMessageDepth);
coverWindow.swapDepths(MyApp.coverWindowDepth);
helpBtn.onRelease = UtilsClasses.DelegateX.create(MyApp, MyApp.onHelpBtnRelease);
var sMes = _parent.getMessage("score");
tfScore.text = sMes != undefined && sMes != "" ? sMes.toUpperCase() : "SCORE";
var sMes = _parent.getMessage("mg_rr1", " ");
tfRound.text = sMes != undefined && sMes != "" ? sMes.toUpperCase() : "ROUND";
