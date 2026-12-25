class controls.popup.distractions.telescope.CTelescopePopUpWindow extends CSmartPopup
{
   var SOUNDS_DEPTH;
   var _aSoundsFX;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var attachMovie;
   var clickAnswer_sfx;
   var depths_num;
   var init_obj;
   var lodedS_num;
   var message_cls;
   var playScreen_sfx;
   var question_mc;
   var stopScreen_sfx;
   var window_mc;
   function CTelescopePopUpWindow(Void)
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.message_cls = this._mcPopupMng.MsgMng;
      this.init_obj = this._mcPopup.oParams;
      this.depths_num = 0;
      this.lodedS_num = 0;
      this.window_mc = this._mcSmartPopup.window_mc;
      this.question_mc = this._mcSmartPopup.window_mc.question_mc;
      this.attachMovie("soundfx_mc","clickAnswer_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("sphinx_answer_click");
      this._aSoundsFX.push(this.clickAnswer_sfx);
      this.attachMovie("soundfx_mc","playScreen_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("startScreen_snd",false);
      this._aSoundsFX.push(this.playScreen_sfx);
      this.attachMovie("soundfx_mc","stopScreen_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("stoptScreen_snd",false);
      this._aSoundsFX.push(this.stopScreen_sfx);
      this.initQuestions();
      this._mcPopup._visible = true;
   }
   function initQuestions(Void)
   {
      this.setMessage(this.message_cls.getMsgById("popup_realm_scope_question"),this.question_mc.mes_txt);
      this.addRb(0,this.message_cls.getMsgById("popup_realm_scope_yes"));
      this.addRb(1,this.message_cls.getMsgById("popup_realm_scope_no"));
   }
   function addRb(__cnt, __mes)
   {
      var _loc4_ = this.question_mc.poz_mc != null ? this.question_mc.poz_mc : this.question_mc.createEmptyMovieClip("poz_mc",1);
      var _loc3_ = _loc4_.createClassObject(mx.controls.RadioButton,__cnt.toString() + "_rb",++this.depths_num);
      _loc3_.groupName = "a";
      _loc3_.addEventListener("click",utils.delegate.DelegateX.create(this,this.onSelectAnswer));
      _loc3_._x = 0;
      _loc3_._y = (_loc3_.height + 40) * __cnt;
      var _loc2_ = _loc4_.createTextField(__cnt.toString() + "_txt",++this.depths_num,_loc3_._x + _loc3_.width / 2,_loc3_._y,460,32);
      _loc2_.autoSize = "left";
      _loc2_.selectable = false;
      _loc2_.text = "";
      _loc2_.textColor = 16777215;
      this.setMessage(__mes,_loc2_);
      if(__cnt == 0)
      {
         _loc4_.attachMovie("coin_mc","coin_mc",++this.depths_num,{_x:_loc2_._x + _loc2_._width + 10,_y:_loc2_._y + _loc2_._height - _loc2_.textHeight + 4});
      }
      _loc4_._x = this.question_mc.mes_txt._width / 2 - _loc4_._width / 2;
      _loc4_._y = this.question_mc.mes_txt._y + this.question_mc.mes_txt._height + 20;
   }
   function setMessage(__str, __txt)
   {
      this.setDefTextFormat(__txt);
      __txt.text = __str.toUpperCase();
   }
   function setDefTextFormat(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont";
      _loc1_.size = 24;
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function onSelectAnswer(__obj)
   {
      this.clickAnswer_sfx.playSound(1);
   }
   function loadScreens(Void)
   {
      var _loc2_ = utils.storages.CStaticStorage.getData("PATH_ZONE") + "realm_scope_screen_" + this.init_obj.id.toString() + ".swf";
      this.window_mc.screen0_mc.container_mc.loadMovie(_loc2_);
      this.window_mc.screen1_mc.container_mc.loadMovie(_loc2_);
   }
   function onLoadComplete(Void)
   {
      if(++this.lodedS_num == 2)
      {
         this.window_mc.play();
         this.playScreen_sfx.playSound(1);
      }
   }
   function stopScreen(Void)
   {
      this.playScreen_sfx.stopSound();
      this.stopScreen_sfx.playSound(1);
   }
   function clickOnOk(Void)
   {
      this._mcPopupMng.playClickSFX();
      if(this.window_mc._currentframe > 7)
      {
         this.closePopup();
         return undefined;
      }
      var _loc2_;
      if(this.question_mc.poz_mc["0_rb"].selected)
      {
         if(this._mcRoot.User.getBalance() < 10)
         {
            _loc2_ = this.message_cls.getMsgById("mart_sor",[this.message_cls.getMsgById("coins")]);
            this._mcRoot.popupMng_mc.openPopup("small",_loc2_,0);
            this.closePopup();
            return undefined;
         }
         this._mcRoot.User.changeBalance(-10);
         this.window_mc.play();
      }
      else if(this.question_mc.poz_mc["1_rb"].selected)
      {
         this.closePopup();
      }
      else
      {
         this._mcPopupMng.openPopup("small",this.message_cls.getMsgById("popup_select_answer"),5);
      }
   }
   function clickOnClose(Void)
   {
      this._mcPopupMng.playClickSFX();
      this.closePopup();
   }
   function closePopup(Void)
   {
      this.init_obj.owner_mc[this.init_obj.fun]();
      this._mcPopupMng.closePopup(this._mcPopup);
   }
}
