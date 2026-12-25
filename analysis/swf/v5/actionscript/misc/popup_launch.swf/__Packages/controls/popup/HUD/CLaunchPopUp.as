class controls.popup.HUD.CLaunchPopUp extends CSmartPopup
{
   var _aCrds;
   var _aItems;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _nSelectedIndex;
   var _nShowIndex;
   var _parent;
   var _sfxClick;
   function CLaunchPopUp()
   {
      super();
      this._mcPopup.type = "launch";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this.setDefaultFont(this._mcSmartPopup.title_txt);
      this._aCrds = new Array({x:202,y:210},{x:303,y:210},{x:404,y:210},{x:505,y:210});
      this._nShowIndex = 0;
      this.selectItem(null);
      this.setItems();
      this.initSounds();
      this._mcSmartPopup.left_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnPrev);
      this._mcSmartPopup.right_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNext);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcPopup._visible = true;
   }
   function setItems(Void)
   {
      CLogger.trace("CLaunchPopUp::setItems: " + this._mcRoot.QuestMng.getActiveQuests().length);
      this._aItems = new Array();
      var _loc3_ = this._mcRoot.QuestMng.getActiveQuests();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc3_[_loc2_]._sShowMode = "short";
         this._aItems.push(new Object({id:"quest",cnt:1,title:_loc3_[_loc2_]._sName,launch:{owner:this._mcPopupMng,func:"openSmartPopup",args:["quest",_loc3_[_loc2_]]}}));
         _loc2_ = _loc2_ + 1;
      }
      this.showItems();
   }
   function showItems(Void)
   {
      CLogger.trace("CLaunchPopUp::showItems: " + this._nShowIndex + "  " + this._aItems.length);
      this._nShowIndex = this._nShowIndex <= this._aItems.length - 1 ? this._nShowIndex : this._aItems.length - 1;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < 4)
      {
         this._mcSmartPopup["item" + _loc2_ + "_mc"].removeMovieClip;
         _loc4_ = this._nShowIndex + _loc2_;
         if(this._aItems[_loc4_] != null)
         {
            _loc3_ = this._mcSmartPopup.attachMovie(this._aItems[_loc4_].id,"item" + _loc2_ + "_mc",100 + _loc2_);
            _loc3_._x = this._aCrds[_loc2_].x;
            _loc3_._y = this._aCrds[_loc2_].y;
            _loc3_._btn.onRelease = this.clickOnItem;
            _loc3_._btn.addHint(this._aItems[_loc4_].title);
            _loc3_._txt.text = this._aItems[_loc4_].cnt <= 1 ? "" : this._aItems[_loc4_].cnt;
            _loc3_.index = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(this._nSelectedIndex < this._nShowIndex || this._nSelectedIndex > this._nShowIndex + 4)
      {
         this._nSelectedIndex = null;
      }
      this.selectItem(this._nSelectedIndex);
   }
   function selectItem(index)
   {
      var _loc2_;
      if(index == null)
      {
         this._nSelectedIndex = null;
         this._mcSmartPopup.selector_mc._visible = false;
         this._mcSmartPopup.title_txt.text = "";
      }
      else
      {
         this._sfxClick.playSound(1);
         if(this._nSelectedIndex != null && this._nSelectedIndex == index)
         {
            _loc2_ = this._aItems[this._nShowIndex + this._nSelectedIndex].launch;
            if(_loc2_ != null)
            {
               _loc2_.owner[_loc2_.func](_loc2_.args[0],_loc2_.args[1],_loc2_.args[2],_loc2_.args[3]);
               this.closePopup();
            }
         }
         else
         {
            this._nSelectedIndex = index;
            this._mcSmartPopup.selector_mc._x = this._aCrds[this._nSelectedIndex].x;
            this._mcSmartPopup.selector_mc._visible = true;
            this._mcSmartPopup.title_txt.text = this._aItems[this._nShowIndex + this._nSelectedIndex].title;
         }
      }
   }
   function clickOnItem(Void)
   {
      this._parent._parent.code_mc.selectItem(this._parent.index);
   }
   function clickOnPrev(Void)
   {
      this._sfxClick.playSound(1);
      if(this._nShowIndex > 0)
      {
         this._nShowIndex -= 1;
         this.showItems();
      }
   }
   function clickOnNext(Void)
   {
      this._sfxClick.playSound(1);
      if(this._nShowIndex + 4 < this._aItems.length)
      {
         this._nShowIndex += 1;
         this.showItems();
      }
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function initSounds(Void)
   {
   }
}
