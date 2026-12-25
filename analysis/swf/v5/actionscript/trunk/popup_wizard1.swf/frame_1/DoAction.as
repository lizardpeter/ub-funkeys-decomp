function onDPUpdated(dp)
{
   if(dp != null && oCurrCategory != null && oCurrCategory.dp == dp)
   {
      selectCategory(nCatIndex);
   }
}
function onUpdateSplashList(Void)
{
   this.root.User._Trunk._bLabSplash = true;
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
   clearMatrix();
   selectItem(null);
   if(oCurrCategory == null)
   {
      return undefined;
   }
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
function clearMatrix(Void)
{
   var _loc2_ = aIcons.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_)
   {
      aIcons[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   nItemSelectedIndex = null;
   aIcons = new Array();
}
function initMatrix(Void)
{
   list_mc._y = 166;
   var _loc8_ = aItemsDP.length;
   var _loc10_ = Math.ceil(_loc8_ / oMatrix.cntX);
   var _loc6_ = _loc10_ >= 5 ? oMatrix.dy : 320 / _loc10_;
   var _loc7_ = _loc8_ >= oMatrix.cntX ? oMatrix.cntX : _loc8_;
   var _loc9_ = _loc10_ < 5;
   var _loc2_ = 0;
   var _loc4_;
   var _loc5_;
   var _loc1_;
   var _loc3_;
   while(_loc2_ < _loc8_)
   {
      _loc4_ = Math.floor(_loc2_ / _loc7_);
      _loc5_ = _loc2_ % _loc7_;
      _loc1_ = list_mc.attachMovie("bubble_mc","icon" + _loc2_,ITEM_DEPTH + _loc2_);
      _loc3_ = !_loc9_ ? 100 - Math.floor(Math.random() * 2) * 5 : 100 + Math.floor(Math.random() * 5) * 10;
      _loc1_._btn._xscale = _loc1_._btn._yscale = _loc3_;
      _loc1_.mask_mc._xscale = _loc1_.mask_mc._yscale = _loc3_;
      _loc1_.ring_mc._xscale = _loc1_.ring_mc._yscale = _loc3_;
      _loc1_._x = oMatrix.startX + _loc5_ * oMatrix.dx + _loc1_._width * 0.5 + Math.floor(Math.random() * (oMatrix.dx - _loc1_._width - 2)) + 1;
      _loc1_._y = oMatrix.startY + _loc4_ * _loc6_ + _loc1_._height * 0.5 + Math.floor(Math.random() * (_loc6_ - _loc1_._height - 2)) + 1;
      _loc1_.index = _loc2_;
      aIcons.push(_loc1_);
      _loc2_ = _loc2_ + 1;
   }
   listHeight = _loc10_ * oMatrix.dy + 20;
}
function showItems(Void)
{
   initMatrix();
   var _loc4_ = aIcons.length;
   var _loc3_ = !(oCurrCategory.id == "items" || oCurrCategory.id == "cleanings") ? String(utils.storages.CStaticStorage.getData("PATH_TRUNK")) : String(utils.storages.CStaticStorage.getData("PATH_ITEMS"));
   var _loc2_ = 0;
   while(_loc2_ < _loc4_)
   {
      aIcons[_loc2_].img_mc.container_mc.removeMovieClip();
      aIcons[_loc2_].img_mc.createEmptyMovieClip("container_mc",1);
      aIcons[_loc2_].img_mc.container_mc.loadMovie(_loc3_ + aItemsDP[_loc2_].data.iconurl);
      aIcons[_loc2_].img_mc._visible = false;
      aIcons[_loc2_].img_mc.data = aItemsDP[_loc2_].data;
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
            this.container_mc._btn.enabled = false;
            this.container_mc._x = this.container_mc._width * -0.5;
            this.container_mc._y = this.container_mc._height * -0.5;
            this._visible = true;
            this.onEnterFrame = null;
         }
      };
      aIcons[_loc2_]._btn.onRelease = utils.delegate.DelegateX.create(this,clickOnItem,aIcons[_loc2_].index);
      aIcons[_loc2_]._btn.addHint(aItemsDP[_loc2_].data.name);
      aIcons[_loc2_]._btn.enabled = true;
      aIcons[_loc2_].num_txt.text = root.Format.triadFormatter(parseInt(aItemsDP[_loc2_].cost));
      if(aItemsDP[_loc2_].discount != null && aItemsDP[_loc2_].discount == "1")
      {
         aIcons[_loc2_].num_txt.textColor = 16776448;
      }
      else
      {
         aIcons[_loc2_].num_txt.textColor = 16777215;
      }
      _loc2_ = _loc2_ + 1;
   }
   listPrev_btn._visible = listNext_btn._visible = listHeight > 366;
}
function clickOnItem(index)
{
   sfxClick.playSound(1);
   selectItem(index);
}
function selectItem(index)
{
   var _loc4_;
   if(index == null)
   {
      oCurrItem = null;
      itemPreview_mc.content_mc.removeMovieClip();
      itemPreview_mc.avatar_mc.removeMovieClip();
      buy_btn._visible = false;
      desc_btn._visible = false;
      item_txt._visible = false;
   }
   else
   {
      if(oCurrItem != null && index != null && oCurrItem == aItemsDP[index])
      {
         return undefined;
      }
      oCurrItem = aItemsDP[index];
      aIcons[index].ring_mc.play();
      buy_btn._visible = true;
      desc_btn._visible = oCurrItem.data.info != null && oCurrItem.data.info != "";
      item_txt.text = oCurrItem.data.name + "\nCOST: " + root.Format.triadFormatter(parseInt(oCurrItem.cost)) + " LOOT";
      item_txt._visible = true;
      itemPreview_mc._visible = false;
      itemPreview_mc.container_mc.removeMovieClip();
      itemPreview_mc.avatar_mc.removeMovieClip();
      _loc4_ = !(oCurrItem.catid == "items" || oCurrCategory.id == "cleanings") ? String(utils.storages.CStaticStorage.getData("PATH_TRUNK")) + oCurrItem.data.url : String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + oCurrItem.data.fill;
      if(oCurrItem.data.isPaint)
      {
         if(oCurrItem.data.loc == "floor")
         {
            itemPreview_mc.attachMovie("floorPreview_mc","content_mc",10,{itemData:oCurrItem.data});
         }
         else
         {
            itemPreview_mc.attachMovie("paintPreview_mc","content_mc",10,{itemData:oCurrItem.data});
         }
         itemPreview_mc._x = 487;
         itemPreview_mc._y = 272;
      }
      else
      {
         itemPreview_mc.createEmptyMovieClip("content_mc",10);
         itemPreview_mc.content_mc.createEmptyMovieClip("container_mc",1);
         itemPreview_mc.content_mc._visible = false;
         itemPreview_mc.content_mc.data = oCurrItem.data;
         itemPreview_mc.content_mc.type = oCurrItem.catid;
         if(oCurrItem.catid == "moods" || oCurrItem.catid == "familiars" || oCurrItem.catid == "jammers")
         {
            itemPreview_mc.attachMovie("defaultFunkey_mc","avatar_mc",oCurrItem.catid != "moods" ? 5 : 15);
         }
         itemPreview_mc.content_mc.container_mc.loadMovie(_loc4_);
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
                  if(this.data.m_x == null)
                  {
                     this._parent._x = 442 + Math.round((263 - this.container_mc._width) * 0.5);
                  }
                  else
                  {
                     this._parent._x = 573 + this.data.m_x;
                  }
                  if(this.data.m_y == null)
                  {
                     this._parent._y = 239 + Math.round((235 - this.container_mc._height) * 0.5);
                  }
                  else
                  {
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
      }
   }
}
function clickOnListUp(Void)
{
   sfxClick.playSound(1);
   scDir = 1;
   scDelta = 1;
   this.onEnterFrame = scrollList;
}
function clickOnListDown(Void)
{
   sfxClick.playSound(1);
   scDir = -1;
   scDelta = 1;
   this.onEnterFrame = scrollList;
}
function scrollList(Void)
{
   scSpeed += scDelta;
   if(scSpeed <= 0)
   {
      this.onEnterFrame = null;
      scDelta = 0;
      scSpeed = 0;
      return undefined;
   }
   if(scSpeed > 5)
   {
      scSpeed = 5;
   }
   var _loc2_ = list_mc._y + scSpeed * scDir;
   if(_loc2_ > 166)
   {
      list_mc._y = 166;
   }
   else if(_loc2_ + listHeight < 502)
   {
      list_mc._y = 502 - listHeight;
   }
   else
   {
      list_mc._y = _loc2_;
   }
}
function stopScrollList(Void)
{
   scDelta = -1;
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
   var _loc3_;
   if(oCurrItem.catid == "items")
   {
      _loc3_ = root.User.findItem(oCurrItem.id);
      if(_loc3_ != null && oCurrItem.data.isPaint)
      {
         root.popupMng_mc.openPopup("small","You already own that Pattern!",0);
         return undefined;
      }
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
   return false;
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
   splashPopup_mc.removeMovieClip();
   var _loc2_ = this._parent._parent.code_mc._dpSplash[_ord];
   if(_loc2_ != null)
   {
      this.attachMovie("splashPopup_mc","splashPopup_mc",POPUP_DEPTH + 1,{oParams:_loc2_,nOrder:_ord + 1});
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
var listHeight = 0;
var scSpeed = 0;
var scDir = 1;
var scDelta = 0;
var oMatrix = {startX:5,startY:5,dx:110,dy:70,cntX:3};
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
   if(aTemp[i].id == "items" || aTemp[i].id == "moods" || aTemp[i].id == "cleanings")
   {
      aCategories.push(aTemp[i]);
   }
   i++;
}
var sfxClick = this._parent._parent.code_mc._sfxClick;
var aItemsDP = new Array();
var aIcons = new Array();
var oCurrItem = null;
var aLabels = new Array();
aLabels.desc_btn = "DESCRIPTION";
aLabels.buy_btn = "BUY";
setDefaultFont(item_txt);
setDefaultFont(cat_txt);
catPrev_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnCatPrev);
catNext_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnCatNext);
listPrev_btn.onPress = utils.delegate.DelegateX.create(this,clickOnListUp);
listNext_btn.onPress = utils.delegate.DelegateX.create(this,clickOnListDown);
listPrev_btn.onRelease = utils.delegate.DelegateX.create(this,stopScrollList);
listNext_btn.onRelease = utils.delegate.DelegateX.create(this,stopScrollList);
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      this._parent._parent.code_mc.onPageLoaded(this);
      if(root.User._Trunk._bLabSplash == false)
      {
         this._parent._parent.code_mc._TrunkPlugin.sendSplashListRequest();
      }
      this.selectCategory(0);
      this.onEnterFrame = null;
   }
};
