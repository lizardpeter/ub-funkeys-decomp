function getData(Void)
{
   return xmlData;
}
function setData(__data)
{
   xmlData = __data;
}
function setActive(__flag)
{
   this.store_mc.setActive(__flag);
}
function updateBittyByte(__bb)
{
   this.store_mc.updateBittyByte(__bb);
}
function getGrid(Void)
{
   return null;
}
function setMusicVolume(__n)
{
   this.store_mc.music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
}
function setLabelForMe(__btn, __txt, __state)
{
   switch(__btn)
   {
      case this.popup_mc.yes_btn:
         __txt.text = this.__yes_label;
         break;
      case this.popup_mc.no_btn:
         __txt.text = this.__no_label;
         break;
   }
   var _loc2_ = __txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   __txt.setTextFormat(_loc2_);
   __txt.setNewTextFormat(_loc2_);
   __txt.embedFonts = true;
   false;
}
stop();
var _fmt = this.load_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.load_txt.setTextFormat(_fmt);
this.load_txt.setNewTextFormat(_fmt);
this.load_txt.embedFonts = true;
delete _fmt;
this._parent.showLoadMessage(load_txt, "welcome", ["mart_" + this._parent.sId]);
var xmlData = new XML();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
