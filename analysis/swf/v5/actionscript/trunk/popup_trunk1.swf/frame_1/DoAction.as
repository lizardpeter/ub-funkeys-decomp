function onDPUpdated(dp)
{
   if(dp != null && oCurrCategory != null && oCurrCategory.dp == dp)
   {
      showItems();
   }
}
function onUpdateSplashList(Void)
{
   this.root.User._Trunk._bTrunkSplash = true;
   openSplashPopup(0);
}
function onReceiveBuy(Void)
{
   if(buyPopup_mc != null)
   {
      buyPopup_mc.removeMovieClip();
   }
   var _loc1_;
   if(splashPopup_mc != null)
   {
      _loc1_ = splashPopup_mc.nOrder;
      splashPopup_mc.removeMovieClip();
      if(_loc1_ != null)
      {
         openSplashPopup(_loc1_);
      }
   }
}
function selectCategory(index)
{
   if(index == null || index < 0 || index >= aCategories.length)
   {
      return undefined;
   }
   nCatIndex = index;
   oCurrCategory = aCategories[nCatIndex];
   cat_txt.text = oCurrCategory.name;
   catPrev_btn._visible = nCatIndex > 0;
   catNext_btn._visible = nCatIndex < aCategories.length - 1;
   initItems();
}
function clickOnCatPrev(Void)
{
   sfxClick.playSound(1);
   if(nCatIndex > 0)
   {
      selectCategory(nCatIndex - 1);
   }
}
function clickOnCatNext(Void)
{
   sfxClick.playSound(1);
   if(nCatIndex < aCategories.length - 1)
   {
      selectCategory(nCatIndex + 1);
   }
}
function initItems(Void)
{
   selectItem(null);
   if(oCurrCategory == null)
   {
      return undefined;
   }
   nItemIndex = -1;
   nItemSelectedIndex = null;
   aItemsDP = oCurrCategory.dp;
   if(oCurrCategory.request.flag)
   {
      showItems();
   }
   else
   {
      oCurrCategory.request.owner[oCurrCategory.request.method]();
   }
}
function initMatrix(Void)
{
   var _loc5_ = 0;
   var _loc3_;
   var _loc4_;
   var _loc2_;
   while(_loc5_ < oMatrix.cntY)
   {
      _loc3_ = 0;
      while(_loc3_ < oMatrix.cntX)
      {
         _loc4_ = _loc5_ * oMatrix.cntX + _loc3_;
         _loc2_ = this.attachMovie("icon_mc","icon" + _loc4_,ITEM_DEPTH + _loc4_);
         _loc2_._visible = false;
         _loc2_._x = oMatrix.startX + _loc3_ * oMatrix.dx;
         _loc2_._y = oMatrix.startY + _loc5_ * oMatrix.dy;
         _loc2_.index = _loc4_;
         aIcons.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      _loc5_ = _loc5_ + 1;
   }
}
function showItems(Void)
{
   if(aIcons.length == 0)
   {
      initMatrix();
   }
   var _loc4_ = aIcons.length;
   var _loc6_ = 0;
   if(nItemIndex >= 0)
   {
      _loc6_ = nItemIndex + _loc4_ <= aItemsDP.length ? nItemIndex : (aItemsDP.length - _loc4_ >= 0 ? aItemsDP.length - _loc4_ : 0);
      if(_loc6_ == nItemIndex)
      {
         return undefined;
      }
   }
   var _loc5_ = !(oCurrCategory.id == "items" || oCurrCategory.id == "cleanings") ? String(utils.storages.CStaticStorage.getData("PATH_TRUNK")) : String(utils.storages.CStaticStorage.getData("PATH_ITEMS"));
   nItemIndex = _loc6_;
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < _loc4_)
   {
      _loc3_ = nItemIndex + _loc2_;
      if(aItemsDP[_loc3_] != null)
      {
         aIcons[_loc2_].img_mc.container_mc.removeMovieClip();
         aIcons[_loc2_].img_mc.createEmptyMovieClip("container_mc",1);
         aIcons[_loc2_].img_mc.container_mc.loadMovie(_loc5_ + aItemsDP[_loc3_].data.iconurl);
         aIcons[_loc2_].img_mc._visible = false;
         aIcons[_loc2_].img_mc.data = aItemsDP[_loc3_].data;
         aIcons[_loc2_].img_mc.type = oCurrCategory.id;
         aIcons[_loc2_].img_mc.onEnterFrame = function()
         {
            if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
            {
               if(this.type == "items" || this.type == "cleanings")
               {
                  if(this.data.frame != null)
                  {
                     this.container_mc.gotoAndStop(this.data.frame);
                  }
                  else
                  {
                     this.container_mc.gotoAndStop(1);
                  }
               }
               else
               {
                  this.container_mc.gotoAndStop("icon_sm");
               }
               this._visible = true;
               this.onEnterFrame = null;
            }
         };
         aIcons[_loc2_]._btn.onRelease = utils.delegate.DelegateX.create(this,clickOnItem,aIcons[_loc2_].index);
         aIcons[_loc2_]._btn.addHint(aItemsDP[_loc3_].data.name);
         aIcons[_loc2_]._btn.enabled = true;
         aIcons[_loc2_]._visible = true;
         aIcons[_loc2_].num_txt.text = root.Format.triadFormatter(parseInt(aItemsDP[_loc3_].cost));
         if(aItemsDP[_loc3_].discount != null && aItemsDP[_loc3_].discount == "1")
         {
            aIcons[_loc2_].num_txt.textColor = 16776448;
         }
         else
         {
            aIcons[_loc2_].num_txt.textColor = 16777215;
         }
      }
      else if(aIcons[_loc2_]._visible)
      {
         aIcons[_loc2_]._visible = false;
         aIcons[_loc2_].img_mc.container_mc.removeMovieClip();
         aIcons[_loc2_]._btn.enabled = false;
         aIcons[_loc2_].num_txt.text = "";
      }
      _loc2_ = _loc2_ + 1;
   }
   listPrev_btn._visible = nItemIndex > 0;
   listNext_btn._visible = _loc3_ + aIcons.length < aItemsDP.length;
}
function clickOnItem(index)
{
   sfxClick.playSound(1);
   selectItem(index);
}
function selectItem(index)
{
   var _loc5_;
   var _loc2_;
   if(index == null)
   {
      oCurrItem = null;
      selector_mc._visible = false;
      itemPreview_mc.content_mc.removeMovieClip();
      itemPreview_mc.avatar_mc.removeMovieClip();
      buy_btn._visible = false;
      desc_btn._visible = false;
      item_txt._visible = false;
   }
   else
   {
      oCurrItem = aItemsDP[nItemIndex + index];
      selector_mc._x = aIcons[index]._x;
      selector_mc._y = aIcons[index]._y;
      selector_mc._visible = true;
      itemPreview_mc._visible = false;
      itemPreview_mc.container_mc.removeMovieClip();
      itemPreview_mc.avatar_mc.removeMovieClip();
      itemPreview_mc.createEmptyMovieClip("content_mc",10);
      itemPreview_mc.content_mc.createEmptyMovieClip("container_mc",1);
      itemPreview_mc.content_mc._visible = false;
      itemPreview_mc.content_mc.data = oCurrItem.data;
      itemPreview_mc.content_mc.type = oCurrItem.catid;
      if(oCurrItem.catid == "moods" || oCurrItem.catid == "familiars" || oCurrItem.catid == "jammers")
      {
         itemPreview_mc.attachMovie("defaultFunkey_mc","avatar_mc",oCurrItem.catid != "moods" ? 5 : 15);
      }
      _loc5_ = !(oCurrItem.catid == "items" || oCurrCategory.id == "cleanings") ? String(utils.storages.CStaticStorage.getData("PATH_TRUNK")) + oCurrItem.data.url : String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + oCurrItem.data.fill;
      itemPreview_mc.content_mc.container_mc.loadMovie(_loc5_);
      itemPreview_mc.content_mc.onEnterFrame = function()
      {
         var _loc2_;
         var _loc3_;
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            if(this.data.frame != null)
            {
               this.container_mc.gotoAndStop(this.data.frame);
            }
            else
            {
               this.container_mc.gotoAndStop(1);
            }
            if(this.type == "items" || this.type == "cleanings")
            {
               if(this.data.m_x == null || this.data.m_y == null)
               {
                  this._parent._x = 442 + Math.round((263 - this.container_mc._width) * 0.5);
                  this._parent._y = 239 + Math.round((235 - this.container_mc._height) * 0.5);
               }
               else
               {
                  this._parent._x = 573 + this.data.m_x;
                  this._parent._y = 389 + this.data.m_y;
               }
               this.container_mc._btn.onRelease = utils.delegate.DelegateX.create(this.container_mc,this.container_mc.clickOnIt);
               _loc2_ = this.container_mc._btn.getDepth();
               _loc3_ = this.container_mc._mc.getDepth();
               if(_loc2_ > _loc3_)
               {
                  this.container_mc._mc.swapDepths(_loc2_);
               }
            }
            else
            {
               this._parent._x = 573;
               this._parent._y = 389;
            }
            this._visible = true;
            this._parent._visible = true;
            this.onEnterFrame = null;
         }
      };
      buy_btn._visible = true;
      desc_btn._visible = oCurrItem.data.info != null && oCurrItem.data.info != "";
      _loc2_ = oCurrItem.data.name;
      if(oCurrItem.catid == "familiars")
      {
         _loc2_ += "\nDURATION: " + (oCurrItem.time != 0 ? root.Format.formatMinutesToDays(oCurrItem.time) : "DOES NOT EXPIRE");
      }
      else if(oCurrItem.catid == "jammers" && oCurrItem.cnt > 1)
      {
         _loc2_ += "\n(PACKAGE OF " + oCurrItem.cnt + ")";
      }
      _loc2_ += "\nCOST: " + root.Format.triadFormatter(parseInt(oCurrItem.cost)) + " LOOT";
      item_txt.text = _loc2_;
      item_txt._visible = true;
   }
}
function clickOnListPrev(Void)
{
   sfxClick.playSound(1);
   nItemIndex -= oMatrix.cntX;
   showItems();
}
function clickOnListNext(Void)
{
   sfxClick.playSound(1);
   nItemIndex += oMatrix.cntX;
   showItems();
}
function clickOnBuy(Void)
{
   if(oCurrItem == null)
   {
      return undefined;
   }
   if(oCurrItem.catid == "moods" && root.User._Trunk.findMood(oCurrItem.id) != null)
   {
      root.popupMng_mc.openPopup("small","YOU ALREADY OWN THAT MOOD!",0);
      return undefined;
   }
   var _loc2_;
   if(oCurrItem.catid == "familiars")
   {
      _loc2_ = root.User._Trunk.findFamiliar(oCurrItem.id);
      if(_loc2_ != null)
      {
         root.popupMng_mc.openPopup("small","YOU ALREADY OWN THAT FAMILIAR!",0);
         return undefined;
      }
   }
   buyPopup_mc.removeMovieClip();
   this.attachMovie("buyPopup_mc","buyPopup_mc",POPUP_DEPTH,{oParams:oCurrItem,nOrder:null});
}
function clikOnBuyYes(oItem, nOrder)
{
   if(oItem == null)
   {
      return false;
   }
   if(this._parent._parent.code_mc.getLootBalance() < parseInt(oItem.cost))
   {
      root.popupMng_mc.openPopup("small",this._parent._parent.code_mc._MsgMng.getMsgById("mart_sor",["LOOT"]),5);
      return false;
   }
   var _loc4_ = {id:oItem.dbid};
   if(oItem.catid == "familiars")
   {
      _loc4_.fa = Number(oCurrItem.data.funkID == root.DataMng.getNormalFunkeyByName(root.User.getBittyByte().name).id);
   }
   var _loc2_ = this._parent._parent.code_mc.getCategoryByID(oItem.catid);
   if(_loc2_ != null)
   {
      _loc2_.buy.owner[_loc2_.buy.method](_loc4_);
   }
   return true;
}
function clickOnDescription(Void)
{
   if(oCurrItem == null)
   {
      return undefined;
   }
   this.attachMovie("infoPopup_mc","infoPopup_mc",POPUP_DEPTH + 1,{oParams:oCurrItem});
}
function openSplashPopup(_ord)
{
   CLogger.trace("trunk1::openSplashPopup: " + _ord);
   splashPopup_mc.removeMovieClip();
   var _loc2_ = this._parent._parent.code_mc._dpSplash[_ord];
   CLogger.trace("trunk1::openSplashPopup: oItem=" + _loc2_.id);
   if(_loc2_ != null)
   {
      this.attachMovie("splashPopup_mc","splashPopup_mc",POPUP_DEPTH + 10,{oParams:_loc2_,nOrder:_ord + 1});
   }
}
function onChangeFunkey(oNewFunkey)
{
   if(oCurrCategory != null && oCurrCategory.id == "familiars")
   {
      refreshCosts();
   }
   if(this.buyPopup_mc != null)
   {
      this.buyPopup_mc.onChangeFunkey(oNewFunkey);
   }
   if(this.splashPopup_mc != null)
   {
      this.splashPopup_mc.onChangeFunkey(oNewFunkey);
   }
}
function refreshCosts(Void)
{
   var _loc3_ = aIcons.length;
   var _loc1_ = 0;
   var _loc2_;
   while(_loc1_ < _loc3_)
   {
      _loc2_ = nItemIndex + _loc1_;
      if(aIcons[_loc1_]._visible)
      {
         aIcons[_loc1_].num_txt.text = root.Format.triadFormatter(parseInt(aItemsDP[_loc2_].cost));
      }
      _loc1_ = _loc1_ + 1;
   }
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
var root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
listPrev_btn._visible = false;
listNext_btn._visible = false;
var oMatrix = {startX:112,startY:181,dx:60,dy:65,cntX:5,cntY:5};
var ITEM_DEPTH = 100;
var SELECTOR_DEPTH = 500;
var POPUP_DEPTH = 1000;
var nCatIndex = 0;
var oCurrCategory = null;
var aCategories = new Array();
var aTemp = this._parent._parent.code_mc._aCategories;
var i = 0;
while(i < aTemp.length)
{
   if(aTemp[i].id == "familiars" || aTemp[i].id == "rooms" || aTemp[i].id == "jammers")
   {
      aCategories.push(aTemp[i]);
   }
   i++;
}
var sfxClick = this._parent._parent.code_mc._sfxClick;
var aItemsDP = new Array();
var aIcons = new Array();
var nItemIndex = -1;
var oCurrItem = null;
var aLabels = new Array();
aLabels.desc_btn = "DESCRIPTION";
aLabels.buy_btn = "BUY";
setDefaultFont(item_txt);
setDefaultFont(cat_txt);
selector_mc.swapDepths(SELECTOR_DEPTH);
catPrev_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnCatPrev);
catNext_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnCatNext);
listPrev_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnListPrev);
listNext_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnListNext);
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      this._parent._parent.code_mc.onPageLoaded(this);
      if(this.root.User._Trunk._bTrunkSplash == false)
      {
         this._parent._parent.code_mc._TrunkPlugin.sendSplashListRequest();
      }
      this.selectCategory(0);
      this.onEnterFrame = null;
   }
};
