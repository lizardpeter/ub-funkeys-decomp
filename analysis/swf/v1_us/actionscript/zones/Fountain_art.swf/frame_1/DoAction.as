function clickOnBtn(__name)
{
   if(__name == undefined || __name == "")
   {
      return undefined;
   }
   var _loc6_ = this[__name + "Btn_mc"];
   var _loc5_ = this[__name + "Ani_mc"];
   var _loc4_ = this[__name + "Fountain_sfx"];
   if(_loc6_ == undefined || _loc5_ == undefined)
   {
      return undefined;
   }
   _loc5_.gotoAndStop("on");
   if(__name == "blue")
   {
      this.blueAni2_mc.sState = "on";
      this.blueAni2_mc.gotoAndPlay("on");
   }
   if(_loc4_ != null)
   {
      _loc4_.playSound(1);
   }
   var _loc3_ = {x:420,y:120};
   localToGlobal(_loc3_);
   this._parent._parent.clickOnObject(this._parent,_loc3_,null,__name);
}
function playIt()
{
}
function stopIt()
{
   var _loc6_ = this.colors_array.length;
   var _loc2_ = 0;
   var _loc3_;
   var _loc5_;
   var _loc4_;
   while(_loc2_ < _loc6_)
   {
      _loc3_ = this[this.colors_array[_loc2_] + "Btn_mc"];
      _loc5_ = this[this.colors_array[_loc2_] + "Ani_mc"];
      _loc4_ = this[this.colors_array[_loc2_] + "Fountain_sfx"];
      if(_loc3_ != null)
      {
         _loc3_.gotoAndStop("off");
      }
      if(_loc5_ != null)
      {
         _loc5_.sState = "off";
         if(this.colors_array[_loc2_] == "blue")
         {
            this.blueAni2_mc.sState = "off";
         }
      }
      if(_loc4_ != null)
      {
         _loc4_.stopSound();
      }
      _loc2_ = _loc2_ + 1;
   }
}
var colors_array = ["blue","brown","green","purple","red"];
this.attachMovie("soundfx_mc","blueFountain_sfx",this.getNextHighestDepth());
this.blueFountain_sfx.init("env_fountain");
this.attachMovie("soundfx_mc","brownFountain_sfx",this.getNextHighestDepth());
this.brownFountain_sfx.init("env_fountain");
this.attachMovie("soundfx_mc","greenFountain_sfx",this.getNextHighestDepth());
this.greenFountain_sfx.init("env_fountain");
this.attachMovie("soundfx_mc","purpleFountain_sfx",this.getNextHighestDepth());
this.purpleFountain_sfx.init("env_fountain");
this.attachMovie("soundfx_mc","redFountain_sfx",this.getNextHighestDepth());
this.redFountain_sfx.init("env_fountain");
