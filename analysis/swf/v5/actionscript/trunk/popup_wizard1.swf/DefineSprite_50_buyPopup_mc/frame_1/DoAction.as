function clickOnYes(Void)
{
   CLogger.trace("BuyPopup::clickOnYes: " + this._parent);
   this._parent.sfxClick.playSound(1);
   if(this._parent.clikOnBuyYes(oParams,nOrder))
   {
      yes_btn._visible = false;
      no_btn._visible = false;
   }
}
function clickOnNo(Void)
{
   this._parent.sfxClick.playSound(1);
   this.removeMovieClip();
}
function onChangeFunkey(oNewFunkey)
{
   if(oParams.catid == "familiars")
   {
      title_txt.text = "DO YOU WANT TO BUY THE \n" + oParams.data.name + "\nFOR " + this._parent.root.Format.triadFormatter(parseInt(oParams.cost)) + " LOOT?";
   }
}
function initScroll(Void)
{
   slider_mc._visible = false;
   sliderBg_mc._visible = false;
   start_x = slider_mc._x;
   min_y = 431;
   max_y = 185;
   sl_length = min_y - max_y;
   slider_mc._y = max_y;
   slider_mc.onPress = utils.delegate.DelegateX.create(this,onSliderPress);
   slider_mc.onRelease = utils.delegate.DelegateX.create(this,onSliderRelease);
   slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this,onSliderRelease);
   _global.setTimeout(this,"refreshSlider",50);
}
function refreshSlider(Void)
{
   slider_mc._visible = info_txt.maxscroll > 1;
   sliderBg_mc._visible = info_txt.maxscroll > 1;
}
function onSliderPress(Void)
{
   slider_mc.startDrag(false,start_x,min_y,start_x,max_y);
   this.onMouseMove = utils.delegate.DelegateX.create(this,onSliderMove);
}
function onSliderMove(Void)
{
   var _loc2_ = sl_length / (info_txt.maxscroll - 1);
   var _loc1_ = Math.abs(min_y - sl_length - slider_mc._y);
   info_txt.scroll = Math.round(_loc1_ / _loc2_) + 1;
}
function onSliderRelease(Void)
{
   slider_mc.stopDrag();
   delete this.onMouseMove;
}
function setLabelForMe(__btn, __txt)
{
   setDefaultFont(__txt);
   var _loc1_ = String(__btn).split(".");
   var _loc2_ = _loc1_[_loc1_.length - 1];
   if(aLabels[_loc2_] != null)
   {
      __txt.text = aLabels[_loc2_];
   }
}
function setDefaultFont(__txt)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
}
var aLabels = new Array();
aLabels.yes_btn = "YES PLEASE";
aLabels.no_btn = "NO THANKS";
setDefaultFont(title_txt);
title_txt.text = "DO YOU WANT TO BUY THE \n" + oParams.data.name + "\nFOR " + this._parent.root.Format.triadFormatter(parseInt(oParams.cost)) + " LOOT?";
setDefaultFont(info_txt);
info_txt.text = !(oParams.data.info != null && oParams.data.info != "") ? "" : oParams.data.info;
var start_x;
var min_y;
var max_y;
var sl_length;
initScroll();
img_mc._visible = false;
if(oParams.catid == "items" && oParams.data.isPaint)
{
   if(oParams.data.loc == "floor")
   {
      img_mc.attachMovie("floorPreview_mc","content_mc",10,{itemData:oParams.data});
   }
   else
   {
      img_mc.attachMovie("paintPreview_mc","content_mc",10,{itemData:oParams.data});
   }
   img_mc._x = 461;
   img_mc._y = 259;
}
else
{
   img_mc.createEmptyMovieClip("content_mc",10);
   img_mc.content_mc.createEmptyMovieClip("container_mc",1);
   img_mc.content_mc._visible = false;
   img_mc.content_mc.data = oParams.data;
   img_mc.content_mc.type = oParams.catid;
   if(oParams.catid == "moods" || oParams.catid == "familiars" || oParams.catid == "jammers")
   {
      var nDepth = oParams.catid != "moods" ? 5 : 15;
      img_mc.attachMovie("defaultFunkey_mc","avatar_mc",nDepth);
      img_mc.avatar_mc._visible = false;
   }
   var sURL = !(oParams.catid == "items" || oParams.catid == "cleanings") ? String(utils.storages.CStaticStorage.getData("PATH_TRUNK")) + oParams.data.url : String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + oParams.data.fill;
   img_mc.content_mc.container_mc.loadMovie(sURL);
   img_mc.content_mc.onEnterFrame = function()
   {
      var _loc2_;
      var _loc3_;
      if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
      {
         this.container_mc._btn.onRelease = utils.delegate.DelegateX.create(this.container_mc,this.container_mc.clickOnIt);
         if(this.data.frame != null)
         {
            this.container_mc.gotoAndStop(this.data.frame);
         }
         else
         {
            this.container_mc.gotoAndStop(1);
         }
         _loc2_ = this.container_mc._btn.getDepth();
         _loc3_ = this.container_mc._mc.getDepth();
         if(_loc2_ > _loc3_)
         {
            this.container_mc._mc.swapDepths(_loc2_);
         }
         if(this.type == "items" || this.type == "cleanings")
         {
            if(this.data.m_x == null)
            {
               this._parent._x = 400 + Math.round((300 - this.container_mc._width) * 0.5);
            }
            else
            {
               this._parent._x = 550 + this.data.m_x;
            }
            if(this.data.m_y == null)
            {
               this._parent._y = 240 + Math.round((200 - this.container_mc._height) * 0.5);
            }
            else
            {
               this._parent._y = 370 + this.data.m_y;
            }
         }
         else
         {
            this._parent._x = 550;
            this._parent._y = 370;
         }
         this._visible = true;
         this._parent.avatar_mc._visible = true;
         this._parent._visible = true;
         this.onEnterFrame = null;
      }
   };
}
back_btn.useHandCursor = false;
