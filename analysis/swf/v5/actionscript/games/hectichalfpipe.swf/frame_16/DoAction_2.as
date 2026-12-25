function A_TrainingArrows()
{
   i = 1;
   while(i < 50)
   {
      if(movesScreen["arrows_" + i]._currentframe == undefined)
      {
         return undefined;
      }
      i++;
   }
}
function A_HideTrainingArrows()
{
   var _loc2_ = 1;
   while(_loc2_ < 20)
   {
      _root.trainingarrows["ar" + _loc2_]._visible = false;
      _root.trainingarrows["ar" + _loc2_].gotoAndStop(1);
      _loc2_ = _loc2_ + 1;
   }
}
function A_ShowTrainingArrows()
{
   var _loc2_ = 1;
   while(_loc2_ < 20)
   {
      _root.trainingarrows["ar" + _loc2_]._visible = true;
      _root.trainingarrows["ar" + _loc2_].gotoAndStop(1);
      _loc2_ = _loc2_ + 1;
   }
}
function A_ControlArrow()
{
   var _loc1_ = 1;
   while(_loc1_ < newArr.length + 1)
   {
      arrows2["ar" + _loc1_]._visible = true;
      arrows2["ar" + _loc1_].gotoAndStop(newArr[_loc1_ - 1]);
      _loc1_ = _loc1_ + 1;
   }
   _loc1_ = newArr.length + 1;
   while(_loc1_ < 20)
   {
      arrows2["ar" + _loc1_]._visible = false;
      _loc1_ = _loc1_ + 1;
   }
   arrows2._x = 750 - newArr.length * 30;
}
function A_ResetArrow()
{
   arrowsarray.length = 0;
   whatmousemove = 0;
   arrows._x = 720;
   var _loc1_ = 1;
   while(_loc1_ <= arrowslength)
   {
      arrows2["ar" + _loc1_]._visible = false;
      _loc1_ = _loc1_ + 1;
   }
}
function A_StartEnergyMode()
{
   slowmode._visible = true;
   _root.energyVariable = 5;
}
function A_StopEnergyMode()
{
   slowmode._visible = false;
   _root.energyVariable = 1;
}
function A_CheckAMP()
{
   if(ampenergy.hitTest(halfPipe.heroMc.hit_mc))
   {
      startenergy = true;
      A_StartEnergyMode();
   }
   if(startenergy == true)
   {
      ampenergy._visible = false;
      energycounter++;
   }
   if(energycounter == 150)
   {
      A_StopEnergyMode();
      energycounter = 0;
      startenergy = false;
      ampenergy._visible = true;
   }
}
function A_RequestedTrick()
{
   if(_global.sumofvisible == 0)
   {
      hotTrick._visible = false;
      return undefined;
   }
   if(tempcounter > 501)
   {
      tempcounter = 0;
   }
   var _loc3_;
   if(tempcounter == 250)
   {
      tempx = Math.ceil(Math.random() * _global.sumofvisible);
      _loc3_ = 1;
      while(_loc3_ < 15)
      {
         trainingarrows["ar" + _loc3_].gotoAndStop(_root.movesScreen["arrows_" + tempx]["ar" + _loc3_]._currentframe);
         trainingarrows["ar" + _loc3_]._visible = _root.movesScreen["arrows_" + tempx]["ar" + _loc3_]._visible;
         _loc3_ = _loc3_ + 1;
      }
   }
   trainingarrows.thisstring = _root.movesScreen["arrows_" + tempx].thisstring;
   if(tempcounter > 250 && tempcounter < 499)
   {
      if(moveArray[_root.movesScreen["arrows_" + tempx].thisstring].myName == undefined)
      {
         tempcounter = 25;
      }
      _loc3_ = 1;
      while(_loc3_ < 6)
      {
         if(trainingarrows["ar" + _loc3_]._visible && !trainingarrows["ar" + Number(_loc3_ + 1)]._visible)
         {
            game_obj.arrowsInRequest = _loc3_;
         }
         _loc3_ = _loc3_ + 1;
      }
      _root.hotTrickText = moveArray[_root.movesScreen["arrows_" + tempx].thisstring].localizeWord;
      hotTrick._visible = true;
      trainingarrows._visible = true;
      trainingarrows._x = 760 - game_obj.arrowsInRequest * 23;
   }
   else
   {
      _root.hotTrickText = "";
      trainingarrows.thisstring = "";
      hotTrick._visible = false;
      trainingarrows._visible = false;
   }
}
hotTrick._visible = false;
var arrowslength = 13;
var arrowsarray = new Array();
var reguired = new Array();
var Forgivenessaarray = new Array();
var arrows2_arr = new Array();
var arrows3_arr = new Array();
var newArr = new Array();
var key_obj = {};
key_obj._trickReady = false;
key_obj._limitator = 0;
key_obj._arrow = 0;
key_obj._thisKeyReady = true;
key_obj._keylimitator = 0;
key_obj._leftKeyDown = false;
key_obj._rightKeyDown = false;
var whatmousemove = 0;
var startenergy = false;
var energycounter = 0;
A_ResetArrow();
A_StopEnergyMode();
slowmode._visible = false;
okButton.onRelease = function()
{
   trace(thevelocity);
   _root.movesScreen._y = -700;
   unpauseFunction();
   helpScreen._y = -700;
   this._y = -700;
   backPopWindow._visible = false;
};
helpBtnPanel.onRelease = function()
{
   _parent.showHelp();
   Mouse.show();
};
btArrows.onRelease = function()
{
   gamePause(true);
   _root.movesScreen._y = 0;
   _root.helpScreen._y = 0;
   okButton._y = 530;
   backPopWindow._visible = true;
};
back_btn.onRelease = function()
{
   trace("level  " + _root.level);
   movesScreen.training_btn._visible = true;
   _root.level = _root.templevel - 1;
   trace("templevel  " + templevel);
   Mouse.show();
   _root.movesScreen._y = -700;
   eval("_root.musicLoop" + _root.level).start(0,999);
   _root.gotoAndStop("playGameFrame");
   _root.trainingtrick = "";
};
switch_btn.onRelease = function()
{
   var _loc3_ = 0;
   _global.totalArrows = 0;
   _loc3_ = 1;
   while(_loc3_ < 20)
   {
      if(_root.movesScreen["arrows_" + Number(_global.currentChar)]["ar" + _loc3_]._visible == true)
      {
         _global.totalArrows = _global.totalArrows + 1;
      }
      trainingarrows["ar" + _loc3_].gotoAndStop(_root.movesScreen["arrows_" + Number(_global.currentChar)]["ar" + _loc3_]._currentframe);
      trainingarrows["ar" + _loc3_]._visible = _root.movesScreen["arrows_" + Number(_global.currentChar)]["ar" + _loc3_]._visible;
      _loc3_ = _loc3_ + 1;
   }
   _root.trainingtrick = _root.movesScreen["moves_" + Number(_global.currentChar)].text;
   if(_global.currentChar < _global.lastChar)
   {
      _global.currentChar = _global.currentChar + 1;
   }
   else
   {
      _global.currentChar = _global.firstChar;
   }
   trainingarrows._x = 700 - 30 * _global.totalArrows;
};
btnSkipTraining.onRelease = function()
{
   Mouse.show();
   stdDisplayMsg.redOut.gotoAndPlay("blackOutFrame");
   blnGameOn = false;
   _root.endLevel();
};
var firstListener = {};
firstListener.onKeyDown = function()
{
   if(!blnGameOn || blnPauseOn)
   {
      return undefined;
   }
   switch(Key.getCode())
   {
      case 38:
         key_obj._arrow = 1;
         break;
      case 40:
         key_obj._arrow = 3;
         break;
      case 37:
         key_obj._arrow = 4;
         key_obj._leftKeyDown = true;
         break;
      case 39:
         key_obj._arrow = 2;
         key_obj._rightKeyDown = true;
         break;
      case 32:
         if(key_obj._limitator == 0)
         {
            key_obj._arrow = 0;
            key_obj._trickReady = true;
            if(!blnMouseDown)
            {
               blnMouseDown = true;
               startSpotX = _xmouse;
               startSpotY = _ymouse;
               pressTime = my_date.getTime();
               cursor.gotoAndStop("punchFrame");
               _root.splashScreen.attachMovie("cursorSplash","CS" + _root.numSplashes,_root.numSplashes);
               eval("_root.splashScreen.CS" + _root.numSplashes)._x = _xmouse;
               eval("_root.splashScreen.CS" + _root.numSplashes)._y = _ymouse;
               resetTrick();
            }
         }
         _root.numSplashes++;
         key_obj._limitator++;
      default:
         return;
   }
};
firstListener.onKeyUp = function()
{
   if(!blnGameOn || blnPauseOn)
   {
      return undefined;
   }
   switch(Key.getCode())
   {
      case 38:
         key_obj._arrow = 0;
         key_obj._keylimitator = 0;
         key_obj._thisKeyReady = true;
         break;
      case 40:
         key_obj._limitator = 0;
         break;
      case 37:
         key_obj._leftKeyDown = false;
         key_obj._limitator = 0;
         break;
      case 39:
         key_obj._rightKeyDown = false;
         key_obj._limitator = 0;
         break;
      case 32:
         key_obj._limitator = 0;
         key_obj._trickReady = false;
         blnMouseDown = false;
         key_obj._arrow = 0;
         _root.calculateMove();
         resetTrick();
         _root.cursor.gotoAndPlay("punchFrame");
      default:
         return;
   }
};
Key.addListener(firstListener);
