SBGTimer = function()
{
   this.init();
};
SBGTimer.prototype = new MovieClip();
SBGTimer.prototype.init = function()
{
   var _loc1_ = this;
   _loc1_.numStart = 0;
   _loc1_.numRemainder = 0;
   _loc1_.numLastTic = 0;
   _loc1_.numTaskInterval = 0;
   _loc1_.numLastTaskTime = 0;
   _loc1_.numWarningTime = 0;
   _loc1_.blnStop = true;
   _loc1_.blnWarning = false;
   _loc1_.blnBonus = false;
   _loc1_.hColorOff = 1044480;
   _loc1_.hColorOn = 1044480;
   _loc1_.showTime();
};
SBGTimer.prototype.onEnterFrame = function()
{
   var _loc1_ = this;
   if(_loc1_._parent._parent == undefined)
   {
      _loc1_._parent.gotoAndStop(16);
   }
   if(!_loc1_.blnStop)
   {
      _loc1_.tick();
   }
   else if(_loc1_.blnBonus)
   {
      _loc1_.tick();
   }
};
SBGTimer.prototype.tick = function()
{
   var _loc1_ = this;
   var _loc2_ = getTimer();
   if(_loc1_.blnBonus)
   {
      _loc1_.numRemainder -= 1;
      _loc1_.timeBonus();
   }
   else
   {
      _loc1_.numRemainder -= (_loc2_ - _loc1_.numLastTic) / 1000;
      _loc1_.numLastTic = _loc2_;
   }
   _loc1_.showTime();
   if(_loc1_.numRemainder <= 0)
   {
      _loc1_.numRemainder = 0;
      _loc1_.stopTimer();
      _loc1_.showTime();
      if(!_loc1_.blnBonus)
      {
         _loc1_.timesRunOut();
      }
      _loc1_.blnBonus = false;
      pointsIsDone = true;
      trace("POINTS DONE?");
   }
   else if(!_loc1_.blnBonus)
   {
      if(Math.floor(_loc1_.numRemainder) == _loc1_.numWarningTime && !_loc1_.blnWarning)
      {
         _loc1_.blnWarning = true;
         _loc1_.timerWarning();
      }
      if(_loc1_.numTaskInterval > 0 && _loc1_.numLastTaskTime - _loc1_.numRemainder >= _loc1_.numTaskInterval)
      {
         _loc1_.numLastTaskTime = _loc1_.numRemainder;
         _loc1_.doTask();
      }
   }
};
SBGTimer.prototype.showTime = function()
{
   var _loc3_ = this;
   var numCurrTime = Math.round(_loc3_.numRemainder);
   var _loc2_ = Math.floor(numCurrTime / 60);
   var strMinutes = _loc2_ < 10 ? "0" + String(_loc2_) : String(_loc2_);
   var _loc1_ = numCurrTime % 60;
   var strSeconds = _loc1_ < 10 ? "0" + String(_loc1_) : String(_loc1_);
   _loc3_.txtTime.text = strMinutes + ":" + strSeconds;
   _loc3_.txtTimeShadow.text = _loc3_.txtTime.text;
};
SBGTimer.prototype.startTimer = function()
{
   var _loc1_ = this;
   if(_loc1_.numRemainder <= 0)
   {
   }
   else
   {
      _loc1_.numLastTic = getTimer();
      _loc1_.blnStop = false;
      _loc1_.numLastTaskTime = _loc1_.numRemainder;
      _loc2_ = new Color(_loc1_.txtTime);
      _loc2_.setRGB(_loc1_.hColorOn, 16);
      _loc2_ = new Color(_loc1_.mcTime);
      _loc2_.setRGB(_loc1_.hColorOn, 16);
      _loc1_.showTime();
   }
};
SBGTimer.prototype.startTimerAt = function(a_time)
{
   var _loc1_ = this;
   if(a_time <= 0)
   {
   }
   else
   {
      _loc1_.numLastTic = getTimer();
      _loc1_.numRemainder = a_time;
      _loc1_.blnStop = false;
      _loc1_.numLastTaskTime = _loc1_.numRemainder;
      _loc2_ = new Color(_loc1_.txtTime);
      _loc2_.setRGB(_loc1_.hColorOn);
      _loc2_ = new Color(_loc1_.mcTime);
      _loc2_.setRGB(_loc1_.hColorOn, 16);
      _loc1_.showTime();
   }
};
SBGTimer.prototype.stopTimer = function()
{
   var _loc1_ = this;
   _loc1_.blnStop = true;
   var _loc2_ = new Color(_loc1_.txtTime);
   _loc2_.setRGB(_loc1_.hColorOff);
   _loc2_ = new Color(_loc1_.mcTime);
   _loc2_.setRGB(_loc1_.hColorOff);
};
SBGTimer.prototype.getTimer = function()
{
   return Math.floor(this.numRemainder * 10) / 10;
};
SBGTimer.prototype.setTimer = function(a_time)
{
   this.numRemainder = a_time;
   this.showTime();
};
SBGTimer.prototype.setWarningTime = function(a_time)
{
   this.numWarningTime = a_time;
};
SBGTimer.prototype.setTaskInterval = function(a_time)
{
   this.numTaskInterval = a_time;
};
SBGTimer.prototype.startTimeBonus = function()
{
   this.blnBonus = true;
};
SBGTimer.prototype.timerWarning = function()
{
};
SBGTimer.prototype.timesRunOut = function()
{
};
SBGTimer.prototype.doTask = function()
{
};
SBGTimer.prototype.timeBonus = function()
{
   _root.Player.score += 2 * _root.Game.num_curr_round;
};
Object.registerClass("SBGTimer", SBGTimer);
