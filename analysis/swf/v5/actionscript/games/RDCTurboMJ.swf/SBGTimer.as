SBGTimer = function()
{
   this.init();
};
SBGTimer.prototype = new MovieClip();
SBGTimer.prototype.init = function()
{
   this.numStart = 0;
   this.numRemainder = 0;
   this.numLastTic = 0;
   this.numTaskInterval = 0;
   this.numLastTaskTime = 0;
   this.numWarningTime = 0;
   this.blnStop = true;
   this.blnWarning = false;
   this.blnBonus = false;
   this.hColorOff = 3394815;
   this.hColorOn = 16776960;
   this.showTime();
};
SBGTimer.prototype.onEnterFrame = function()
{
   if(!this.blnStop)
   {
      this.tick();
   }
};
SBGTimer.prototype.tick = function()
{
   var _loc2_ = getTimer();
   if(this.blnBonus)
   {
      this.numRemainder -= 1;
      this.timeBonus();
   }
   else
   {
      this.numRemainder -= (_loc2_ - this.numLastTic) / 1000;
      this.numLastTic = _loc2_;
   }
   this.showTime();
   if(this.numRemainder <= 0)
   {
      this.numRemainder = 0;
      this.blnBonus = false;
      this.stopTimer();
      this.showTime();
      this.timesRunOut();
   }
   else if(!this.blnBonus)
   {
      if(Math.floor(this.numRemainder) == this.numWarningTime && !this.blnWarning)
      {
         this.blnWarning = true;
         this.timerWarning();
      }
      if(this.numTaskInterval > 0 && this.numLastTaskTime - this.numRemainder >= this.numTaskInterval)
      {
         this.numLastTaskTime = this.numRemainder;
         this.doTask();
      }
   }
};
SBGTimer.prototype.showTime = function()
{
   var _loc4_ = Math.round(this.numRemainder);
   var _loc3_ = Math.floor(_loc4_ / 60);
   var _loc6_ = _loc3_ >= 10 ? String(_loc3_) : "0" + String(_loc3_);
   var _loc2_ = _loc4_ % 60;
   var _loc5_ = _loc2_ >= 10 ? String(_loc2_) : "0" + String(_loc2_);
   this.txtTime.text = _loc6_ + ":" + _loc5_;
   trace(this.numRemainder);
   if(singleServer.isPlayerMove != undefined)
   {
      if(singleServer.isPlayerMove)
      {
         mcAvatar1.mcHead.mcHead.gotoAndStop(1);
         mcAvatar2.mcHead.mcHead.gotoAndStop(2);
      }
      else
      {
         mcAvatar1.mcHead.mcHead.gotoAndStop(2);
         mcAvatar2.mcHead.mcHead.gotoAndStop(1);
      }
   }
};
SBGTimer.prototype.startTimer = function()
{
   if(this.numRemainder <= 0)
   {
      return undefined;
   }
   this.numLastTic = getTimer();
   this.blnStop = false;
   this.numLastTaskTime = this.numRemainder;
   var _loc2_ = new Color(this.txtTime);
   _loc2_.setRGB(this.hColorOn,16);
   _loc2_ = new Color(this.mcTime);
   _loc2_.setRGB(this.hColorOn,16);
   this.showTime();
};
SBGTimer.prototype.startTimerAt = function(a_time)
{
   if(a_time <= 0)
   {
      return undefined;
   }
   this.numLastTic = getTimer();
   this.numRemainder = a_time;
   this.blnStop = false;
   this.numLastTaskTime = this.numRemainder;
   var _loc2_ = new Color(this.txtTime);
   _loc2_.setRGB(this.hColorOn);
   _loc2_ = new Color(this.mcTime);
   _loc2_.setRGB(this.hColorOn,16);
   this.showTime();
};
SBGTimer.prototype.stopTimer = function()
{
   this.blnStop = true;
   var _loc2_ = new Color(this.txtTime);
   _loc2_.setRGB(this.hColorOff);
   _loc2_ = new Color(this.mcTime);
   _loc2_.setRGB(this.hColorOff);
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
   this.blnBonus = false;
};
SBGTimer.prototype.timerWarning = function()
{
};
SBGTimer.prototype.timesRunOut = function()
{
   singleServer.setTime(!singleServer.isPlayerMove,mahjongg.numMoveTime);
};
SBGTimer.prototype.doTask = function()
{
};
SBGTimer.prototype.timeBonus = function()
{
};
Object.registerClass("SBGTimer",SBGTimer);
