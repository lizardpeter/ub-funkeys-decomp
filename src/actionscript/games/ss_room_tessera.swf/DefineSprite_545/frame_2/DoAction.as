function changeState(ref, state) /*: 4 3 2 */
{
   this._parent.MyApp.rSoundManager.playClickSnd();
   this._parent.MyApp.rSoundManager["turnOnOff" + ref](state);
}
stop();
if(!this._parent.MyApp.rSoundManager.getMusicState())
{
   mcMusic.gotoAndStop(2);
}
if(!this._parent.MyApp.rSoundManager.getSoundState())
{
   mcSnd.gotoAndStop(2);
}
