class controls.popup.HUD.CMagicBoxPopUp extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _aCrds;
   var _aItems;
   var _mcPopup;
   var _mcSmartPopup;
   var _nSelectedIndex;
   var _nShowIndex;
   var _parent;
   var _sfxClick;
   function CMagicBoxPopUp()
   {
      super();
      this._mcPopup.type = "magic_box";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this.setDefaultFont(this._mcSmartPopup.title_txt);
      this._aCrds = new Array({x:202,y:230},{x:283,y:230},{x:364,y:230},{x:445,y:230},{x:526,y:230});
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
      this._aItems = new Array();
      var _loc6_ = this._MsgMng.getMsgById("magicbox_hoodwink");
      if(this._User.hasTalisman())
      {
         this._aItems.push(new Object({id:"hoodwink",cnt:1,title:_loc6_}));
      }
      _loc6_ = this._MsgMng.getMsgById("magicbox_pineapple");
      if(this._User.hasPineapple())
      {
         this._aItems.push(new Object({id:"pineapple",cnt:1,title:_loc6_}));
      }
      _loc6_ = this._MsgMng.getMsgById("magicbox_dreamcatcher");
      var _loc5_ = this._User.getArtefact("dreamcatcher");
      var _loc9_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_.length)
      {
         if(_loc5_[_loc2_].attributes.a == "1")
         {
            _loc9_ = _loc9_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc9_ > 0)
      {
         this._aItems.push(new Object({id:"dreamcatcher",cnt:_loc9_,title:_loc6_}));
      }
      _loc6_ = this._MsgMng.getMsgById("magicbox_keystone");
      var _loc4_ = this._User.getArtefact("keystone");
      _loc9_ = 0;
      _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_].attributes.rid;
         if(_loc3_ == "" || _loc3_ == null)
         {
            _loc9_ = _loc9_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc9_ > 0)
      {
         this._aItems.push(new Object({id:"keystone",cnt:_loc9_,title:_loc6_}));
      }
      this.showItems();
   }
   function showItems(Void)
   {
      this._nShowIndex = this._nShowIndex <= this._aItems.length - 1 ? this._nShowIndex : this._aItems.length - 1;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < 5)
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
      if(this._nSelectedIndex < this._nShowIndex || this._nSelectedIndex > this._nShowIndex + 5)
      {
         this._nSelectedIndex = null;
      }
      this.selectItem(this._nSelectedIndex);
   }
   function selectItem(index)
   {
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
            return undefined;
         }
         this._nSelectedIndex = index;
         this._mcSmartPopup.selector_mc._x = this._aCrds[this._nSelectedIndex].x;
         this._mcSmartPopup.selector_mc._visible = true;
         this._mcSmartPopup.title_txt.text = this._aItems[this._nShowIndex + this._nSelectedIndex].title;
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
      if(this._nShowIndex + 5 < this._aItems.length)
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
