function initFunkeys()
{
   var _loc2_ = aFunkeys.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_)
   {
      aFunkeys[_loc1_].createEmptyMovieClip("_mc",1);
      aFunkeys[_loc1_]._mc._y = -52;
      aFunkeys[_loc1_]._mc._x = -29;
      aFunkeys[_loc1_]._mc.loadMovie(aFunkeys[_loc1_].sURL);
      aFunkeys[_loc1_].step = 1;
      _loc1_ = _loc1_ + 1;
   }
}
function checkLoading()
{
   var _loc3_ = true;
   var _loc4_ = aFunkeys.length;
   var _loc2_ = 0;
   while(_loc2_ < _loc4_)
   {
      if(aFunkeys[_loc2_]._mc.getBytesTotal() == aFunkeys[_loc2_]._mc.getBytesTotal() && aFunkeys[_loc2_]._mc._width > 0)
      {
         aFunkeys[_loc2_].aIdle = new Array("foot_tapping","head_move","scratch_head","look_around");
         aFunkeys[_loc2_]._mc.gotoAndPlay(aFunkeys[_loc2_].direction);
         aFunkeys[_loc2_].onEnterFrame = function()
         {
            if(this.direction == "stop")
            {
               if(this._mc._currentframe > 1)
               {
                  this._mc.gotoAndStop(this.direction);
               }
               this._mc.nRepeat = Math.floor(Math.random() * 3) + 1;
               setTimeout(this._mc.idle_mc,"gotoAndPlay",1000,this.aIdle[Math.floor(Math.random() * this.aIdle.length)]);
               this.onEnterFrame = null;
            }
            else
            {
               this.step = this.step + 1;
               if(this.step > 10)
               {
                  this.step = 1;
                  this._mc.gotoAndPlay(this.direction);
               }
            }
         };
      }
      else
      {
         _loc3_ = false;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(_loc3_)
   {
      this._parent._parent._parent.code_mc.onLoadComplete();
      this.gotoAndPlay(2);
      this.onEnterFrame = null;
   }
}
stop();
var aFunkeys = new Array();
aFunkeys.push(this.funkey1_mc);
this.funkey1_mc.sURL = "funkeys/vlurpV.swf";
aFunkeys.push(this.funkey3_mc);
this.funkey3_mc.sURL = "funkeys/sprocketV.swf";
aFunkeys.push(this.funkey4_mc);
this.funkey4_mc.sURL = "funkeys/ptepV.swf";
aFunkeys.push(this.funkey7_mc);
this.funkey7_mc.sURL = "funkeys/snipe.swf";
aFunkeys.push(this.funkey2_mc);
this.funkey2_mc.sURL = "funkeys/snipeR.swf";
this.funkey2_mc.direction = "stop";
aFunkeys.push(this.funkey5_mc);
this.funkey5_mc.sURL = "funkeys/ptepR.swf";
this.funkey5_mc.direction = "stop";
aFunkeys.push(this.funkey6_mc);
this.funkey6_mc.sURL = "funkeys/vlurpR.swf";
this.funkey6_mc.direction = "stop";
this.initFunkeys();
this.onEnterFrame = checkLoading;
