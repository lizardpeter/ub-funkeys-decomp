function init()
{
   startTimeOut = setTimeout(this,"timeoutLost",30000);
   gameInPause_bln = true;
   catchCount = 0;
   help_mc = attachMovie("helpPopup_mc","help_mc",36);
   help_mc._x = 130;
   help_mc._y = 112;
   help_mc.msgTitle_txt.text = _parent.message_cls.getMsgById("label_help",[]);
   help_mc.msg_txt.text = _parent.message_cls.getMsgById("hench_help_S5",[]);
   go_mc.onPress = mx.utils.Delegate.create(this,playStartAnimation);
   this.attachMovie("soundfx_mc","electrified_sfx",SOUNDS_DEPTH + _aSoundsFX.length).init("Electrified",false);
   this._aSoundsFX.push(this.electrified_sfx);
   this.attachMovie("soundfx_mc","Game_End_Henchmen_sfx",SOUNDS_DEPTH + _aSoundsFX.length).init("Game_End_Henchmen",false);
   this._aSoundsFX.push(this.Game_End_Henchmen_sfx);
   this.attachMovie("soundfx_mc","Game_Start_Henchmen_sfx",SOUNDS_DEPTH + _aSoundsFX.length).init("Game_Start_Henchmen",false);
   this._aSoundsFX.push(this.Game_Start_Henchmen_sfx);
   this.attachMovie("soundfx_mc","Lost_Coins_sfx",SOUNDS_DEPTH + _aSoundsFX.length).init("Lost_Coins",false);
   this._aSoundsFX.push(this.Lost_Coins_sfx);
}
function timeoutLost()
{
   help_mc.removeMovieClip();
   go_mc.swapDepths(12324);
   go_mc.removeMovieClip();
   showOverPopup();
}
function addCharacters(__henchNum)
{
   attachMovie("funk_mc","funk_mc",funkDepth++);
   funkDepth++;
   funk_mc._x = 487;
   funk_mc._y = 407;
   funk_mc.oldX = funk_mc._x;
   funk_mc.oldY = funk_mc._y;
   funk_mc.ifCaught = false;
   var _loc3_ = 0;
   var _loc2_;
   var _loc4_;
   while(_loc3_ < __henchNum)
   {
      _loc2_ = attachMovie("hench_mc","hench_mc" + _loc3_,funkDepth++);
      _loc4_ = findEmptyPoint(true);
      _loc2_._x = _loc4_.x;
      _loc2_._y = _loc4_.y;
      _loc2_.init(this);
      _loc2_.currentQuarter = 1200 * _loc3_;
      _loc2_.tailFrame = 2;
      henchArray.push(_loc2_);
      _loc3_ = _loc3_ + 1;
   }
   henchHalfWidth = henchArray[0]._width / 2;
   catchDistance = henchHalfWidth + funkRadius;
}
function playStartAnimation()
{
   help_mc.removeMovieClip();
   go_mc.gotoAndStop(2);
   this._parent.onStartGame();
   this.Game_Start_Henchmen_sfx.playSound(1);
}
function startGame()
{
   clearTimeout(startTimeOut);
   nScore = 0;
   go_mc.swapDepths(12324);
   go_mc.removeMovieClip();
   addCharacters(3);
   onEnterFrame = mx.utils.Delegate.create(this,onEnterFrameFunction);
   _smcTimer.startNewCountDown(15);
   gameInPause_bln = false;
   funk_mc.startDrag(true);
   var _loc2_ = 0;
   while(_loc2_ < henchArray.length)
   {
      henchArray[_loc2_].startMove(true);
      _loc2_ = _loc2_ + 1;
   }
}
function timerTick()
{
   secondsPassed++;
   if(secondsPassed < 3)
   {
      return undefined;
   }
   score(2);
   secondsPassed = 0;
}
function timeRanOut()
{
   showOverPopup();
}
function pauseGame(_state)
{
   gameInPause_bln = _state;
   if(_state)
   {
      funk_mc.onPress = DelegateX.create(this,pauseGame,false);
      funk_mc.stopDrag();
   }
   else
   {
      funk_mc.onPress = DelegateX.create(this,pauseGame,true);
      funk_mc.startDrag(true);
   }
   var _loc2_ = 0;
   while(_loc2_ < henchArray.length)
   {
      henchArray[_loc2_].pauseMove(_state);
      _loc2_ = _loc2_ + 1;
   }
}
function checkWall(obj)
{
   if(!checkEllipseOut(obj._x,obj._y))
   {
      return undefined;
   }
   moveToCenter(obj);
   paralyseFunkey();
}
function checkEllipseOut(__x, __y, __checkCenter)
{
   var _loc6_ = __x - fieldFocusLeft.x;
   var _loc5_ = __y - fieldFocusLeft.y;
   var _loc2_ = __x - fieldFocusRight.x;
   var _loc1_ = __y - fieldFocusRight.y;
   var _loc9_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
   var _loc8_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   var _loc12_ = _loc9_ + _loc8_;
   if(_loc12_ >= fieldWidth)
   {
      return true;
   }
   var _loc4_;
   var _loc3_;
   var _loc7_;
   if(__checkCenter)
   {
      _loc4_ = __x - funk_mc._x;
      _loc3_ = __y - funk_mc._y;
      _loc7_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc7_ < 150)
      {
         return true;
      }
   }
   return false;
}
function checkHenchFunkey(_obj)
{
   if(funk_mc.ifCaught)
   {
      if(!funk_mc.blinkCount)
      {
         funk_mc.blinkCount = 10;
      }
      funk_mc.blinkCount--;
      if(funk_mc.blinkCount <= 0)
      {
         funk_mc.blinkCount = null;
      }
      return false;
   }
   var _loc3_ = _obj._x - funk_mc._x;
   var _loc2_ = _obj._y - funk_mc._y;
   var _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   if(_loc5_ < catchDistance)
   {
      score(-2);
      this.Lost_Coins_sfx.playSound(1);
      if(_obj.speed == 3)
      {
         _obj.speed = 3.1;
      }
      return true;
   }
   return false;
}
function moveToCenter(_obj)
{
   var _loc4_ = wall_mc._x - _obj._x;
   var _loc3_ = wall_mc._y - _obj._y;
   var _loc2_ = Math.atan2(_loc3_,_loc4_);
   var _loc5_ = Utils.radToAng(_loc2_);
   _obj.newAngleRad = _loc2_;
   moveByPath(_obj);
}
function moveByPath(_obj)
{
   _obj._x += 2 * Math.cos(_obj.newAngleRad);
   _obj._y += 2 * Math.sin(_obj.newAngleRad);
   if(checkEllipseOut(_obj._x,_obj._y))
   {
      moveByPath(_obj);
   }
}
function paralyseFunkey()
{
   score(-2);
   this.electrified_sfx.playSound(1);
   funk_mc.attachMovie("TouchWall_mc","touchWall_mc",5);
   funk_mc.stopDrag();
   _global.setTimeout(this,"reliefFunkey",funkShockPeriod);
}
function reliefFunkey()
{
   funk_mc._alpha = 100;
   if(!gameInPause_bln)
   {
      funk_mc.startDrag(true);
   }
   if(funk_mc.touch_mc)
   {
      funk_mc.touch_mc.removeMovieClip();
   }
   if(funk_mc.touchWall_mc)
   {
      funk_mc.touchWall_mc.removeMovieClip();
   }
   funk_mc.ifCaught = false;
}
function catchFunkey()
{
   funk_mc.ifCaught = true;
   funk_mc.attachMovie("Touch_mc","touch_mc",10,{_x:5,_y:1});
   _global.setTimeout(this,"reliefFunkey",funkShockPeriod);
}
function findEmptyPoint(_excludeCenter)
{
   var _loc2_ = random(fieldWidth) + fieldX;
   var _loc1_ = random(fieldHeight) + fieldY;
   var _loc3_ = {x:_loc2_,y:_loc1_};
   if(checkEllipseOut(_loc2_,_loc1_,_excludeCenter))
   {
      findEmptyPoint(_excludeCenter);
   }
   return _loc3_;
}
function moveHench()
{
   var _loc1_ = 0;
   while(_loc1_ < henchArray.length)
   {
      if(checkHenchFunkey(henchArray[_loc1_]))
      {
         catchFunkey();
         return undefined;
      }
      if(!checkEllipseOut(henchArray[_loc1_]._x,henchArray[_loc1_]._y))
      {
         addHenchTail(henchArray[_loc1_]);
      }
      else
      {
         henchArray[_loc1_].stopMove();
      }
      _loc1_ = _loc1_ + 1;
   }
}
function addHenchTail(_obj)
{
   _obj.tailFrame = _obj.tailFrame - 1;
   if(_obj.tailFrame != 0)
   {
      return undefined;
   }
   var _loc3_ = attachMovie("tailHench_mc","tail_mc" + tailDepth,tailDepth++,{_x:_obj._x,_y:_obj._y,_rotation:_obj._rotation});
   if(_obj.speed == 3)
   {
      _obj.tailFrame = 1;
      _loc3_.init(this,0.5);
   }
   else
   {
      if(_obj.speed == 3.1)
      {
         _obj.tailFrame = 1;
      }
      else
      {
         _obj.tailFrame = 2;
      }
      _loc3_.init(this,1);
   }
   if(tailDepth >= maxTailDepth)
   {
      tailDepth = 1;
   }
}
function addFunckeyTail()
{
   var _loc3_ = funk_mc._x - funk_mc.oldX;
   var _loc2_ = funk_mc._y - funk_mc.oldY;
   if(Math.abs(_loc3_) < 1 && Math.abs(_loc2_) < 1)
   {
      return undefined;
   }
   var _loc5_ = Math.atan2(_loc2_,_loc3_);
   var _loc6_ = Utils.radToAng(_loc5_);
   var _loc4_ = attachMovie("tailFunckey_mc","tail_mc" + tailDepth,tailDepth++,{_x:funk_mc._x,_y:funk_mc._y,_rotation:_loc6_});
   _loc4_.init(this,1);
   if(tailDepth >= maxTailDepth)
   {
      tailDepth = 1;
   }
   funk_mc.oldX = funk_mc._x;
   funk_mc.oldY = funk_mc._y;
}
function removeTail(_obj)
{
   removeMovieClip(_obj);
}
function score(_num)
{
   funk_mc.winAnim_mc.gotoAndPlay(2);
   funk_mc.winAnim_mc.inner_mc.txt.text = _num <= 0 ? _num : "+" + _num;
   nScore += _num * 1;
   catchCount++;
   if(catchCount >= 5)
   {
   }
}
function showOverPopup()
{
   pauseGame(true);
   if(nScore < -10)
   {
      nScore = -10;
   }
   this.Game_End_Henchmen_sfx.playSound(1);
   overPopup = attachMovie("winPopup_mc","overPopup",38000);
   var _loc2_ = "";
   if(nScore > 0)
   {
      _loc2_ = nScore <= 1 ? "YOU WON " + nScore + " COIN" : "YOU WON " + nScore + " COINS";
   }
   else if(nScore < 0)
   {
      if(funk_mc)
      {
         lostCoins_mc = attachMovie("lostCoins_mc","lostCoins_mc",1001);
         lostCoins_mc._x = funk_mc._x;
         lostCoins_mc._y = funk_mc._y;
         lostCoins_mc.swapDepths(funk_mc);
      }
      _loc2_ = nScore >= -1 ? "YOU LOST " + Math.abs(nScore) + " COIN" : "YOU LOST " + Math.abs(nScore) + " COINS";
   }
   else
   {
      _loc2_ = "DRAW";
   }
   overPopup.msg_txt._visible = true;
   overPopup.ok_btn._visible = true;
   overPopup.msg_txt.text = _loc2_;
   CLogger.trace("showOverPopup " + overPopup.msg_txt.text);
   overPopup.bck_btn.onRelease = mx.utils.Delegate.create(this,closeGame);
   setTimeout(this,"closeGame",5000);
}
function closeGame()
{
   _parent.fightOver(nScore);
}
function onEnterFrameFunction()
{
   if(gameInPause_bln)
   {
      return undefined;
   }
   checkWall(funk_mc);
   moveHench();
}
var funkDepth = 1000;
var funkRadius = 24;
var funkShockPeriod = 3000;
var henchHalfWidth;
var catchDistance;
var tailDepth = 1;
var maxTailDepth = 900;
var SOUNDS_DEPTH = 11001;
var startTimeOut;
var fieldWidth = wall_mc._width - 10;
var fieldHeight = wall_mc._height - 10;
var fieldHalfWidth = fieldWidth / 2;
var fieldHalfHeight = fieldHeight / 2;
var fieldFocus = Math.round(Math.sqrt(fieldHalfWidth * fieldHalfWidth - fieldHalfHeight * fieldHalfHeight));
var fieldFocusLeft = {x:wall_mc._x - fieldFocus,y:wall_mc._y};
var fieldFocusRight = {x:wall_mc._x + fieldFocus,y:wall_mc._y};
var fieldX = wall_mc._x - fieldHalfWidth;
var fieldY = wall_mc._y - fieldHalfHeight;
var henchArray = new Array();
var gameInPause_bln;
var nScore = -20;
var catchCount;
var secondsPassed = 0;
var _aSoundsFX = new Array();
init();
