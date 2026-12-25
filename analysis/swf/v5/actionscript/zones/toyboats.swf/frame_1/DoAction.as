function playIt()
{
   this.toy_sfx.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.toy_sfx.stopSound();
   this.gotoAndStop(1);
}
function showBotChat(__id, __crd)
{
   if(this["mc_" + __id].bubble_mc != null)
   {
      return undefined;
   }
   var _loc9_ = this.zone_mc.objDataSet.getBittyData(__id).name;
   var _loc3_ = this.zone_mc.objDataSet.getBittyNormalByName(_loc9_.toUpperCase());
   var _loc7_;
   var _loc6_;
   var _loc5_;
   var _loc4_;
   var _loc2_;
   if(_loc3_ != null && _loc3_.aBotChat != null)
   {
      _loc7_ = this.bitty_mc.getData();
      _loc6_ = !(_loc7_ != null && (_loc7_.mega || _loc7_.special != "0")) ? "" : _loc7_.id;
      _loc5_ = new Array();
      _loc4_ = _loc3_.aBotChat.length;
      _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_.aBotChat[_loc2_].id == _loc6_)
         {
            _loc5_.push(_loc3_.aBotChat[_loc2_].phrase);
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc4_ = _loc5_.length;
      if(_loc4_ > 0)
      {
         txt = _loc5_[Math.floor(Math.random() * _loc4_)];
      }
   }
   if(txt != "")
   {
      this["mc_" + __id].owner = this.zone_mc;
      this.localToGlobal(__crd);
      this.zone_mc.globalToLocal(__crd);
      this["mc_" + __id].bubble_mc = new CChatBubble(txt,this["mc_" + __id],__crd);
      CLogger.trace(this[_loc9_.toLowerCase() + "_sfx"]);
      this[_loc9_.toLowerCase() + "_sfx"].playSound(1);
   }
}
stop();
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
if(toy_sfx == null)
{
   this.toy_sfx = this.attachMovie("soundfx_mc","toy_sfx",this.getNextHighestDepth());
   this.toy_sfx.init("env_fountain");
   this.zone_mc.addSFXSound(this.toy_sfx);
   this.lotus_sfx = this.attachMovie("soundfx_mc","lotus_sfx",this.getNextHighestDepth());
   this.lotus_sfx.init("bchat_lotus");
   this.zone_mc.addSFXSound(this.lotus_sfx);
   this.scratch_sfx = this.attachMovie("soundfx_mc","scratch_sfx",this.getNextHighestDepth());
   this.scratch_sfx.init("bchat_scratch");
   this.zone_mc.addSFXSound(this.scratch_sfx);
   this.fallout_sfx = this.attachMovie("soundfx_mc","fallout_sfx",this.getNextHighestDepth());
   this.fallout_sfx.init("bchat_fallout");
   this.zone_mc.addSFXSound(this.fallout_sfx);
   this.glub_sfx = this.attachMovie("soundfx_mc","glub_sfx",this.getNextHighestDepth());
   this.glub_sfx.init("bchat_glub");
   this.zone_mc.addSFXSound(this.glub_sfx);
}
var i = 0;
while(i < 4)
{
   this["_btn" + i.toString()].useHandCursor = false;
   i++;
}
