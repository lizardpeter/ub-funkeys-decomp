class controls.popup.postcard.CPostcardPopUpWindow extends MovieClip
{
   var active_bln;
   var alphaStep_num;
   var cash_mc;
   var change_sfx;
   var container_mc;
   var costCard_num;
   var current_num;
   var imagePath_str;
   var left_btn;
   var mail_mc;
   var mask_mc;
   var nomoney_bln;
   var onEnterFrame;
   var owner;
   var pur_btn;
   var right_btn;
   var root;
   var select_sfx;
   var send_sfx;
   var sliders_arr;
   var step_num;
   var text;
   var type_str;
   var width_num;
   var zone_str;
   function CPostcardPopUpWindow(Void)
   {
      super();
      _global.setTimeout(this,"init",100);
   }
   function init(Void)
   {
      this.active_bln = false;
      this.nomoney_bln = false;
      this.type_str = this._parent.type_str != null ? this._parent.type_str : "";
      this.costCard_num = 0;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.imagePath_str = String(utils.storages.CStaticStorage.getData("PATH_MISC",""));
      this.container_mc.setMask(this.mask_mc);
      this.zone_str = this._parent._parent.zone_str;
      this.sliders_arr = this.root.DataMng.getPostCardsByZone(this.zone_str);
      CLogger.trace("sliders_arr = " + this.sliders_arr);
      this.width_num = 525;
      this.current_num = 0;
      var _loc2_ = this.cash_mc.coin_txt.getTextFormat();
      _loc2_.font = "DefFont_bi";
      this.cash_mc.coin_txt.setTextFormat(_loc2_);
      this.cash_mc.coin_txt.setNewTextFormat(_loc2_);
      this.cash_mc.coin_txt.embedFonts = true;
      _loc2_ = this.mail_mc.inputMail_txt.getTextFormat();
      _loc2_.font = "DefFont_bi";
      this.mail_mc.inputMail_txt.setTextFormat(_loc2_);
      this.mail_mc.inputMail_txt.setNewTextFormat(_loc2_);
      this.mail_mc.inputMail_txt.embedFonts = true;
      delete [_loc2_];
      this.mail_mc.inputMail_txt.restrict = "A-Z a-z 0-9 @ . & - _ ^";
      this.mail_mc.inputMail_txt.text = this.root.MsgMng.getMsgById("mail_enter_adreess");
      this.mail_mc.inputMail_txt.onSetFocus = function()
      {
         this.text = "";
      };
      this.initSound();
      this.createSliders();
   }
   function initSound(Void)
   {
      this.attachMovie("soundfx_mc","change_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","select_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","send_sfx",this.getNextHighestDepth());
      this.change_sfx.init("postcard_change" + this.type_str);
      this.select_sfx.init("postcard_select" + this.type_str);
      this.send_sfx.init("postcard_send" + this.type_str);
   }
   function createSliders(Void)
   {
      var _loc4_ = this.sliders_arr.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this.container_mc.createEmptyMovieClip("slide" + _loc2_.toString() + "_mc",_loc2_);
         CLogger.trace("URL = " + this.sliders_arr[_loc2_].url);
         _loc3_.createEmptyMovieClip("cont_mc",1).loadMovie(this.imagePath_str + this.sliders_arr[_loc2_].url);
         _loc3_._x = this.width_num * _loc2_;
         _loc2_ = _loc2_ + 1;
      }
      this.onSelectSlide();
   }
   function onPurClick(Void)
   {
      this.select_sfx.playSound(1);
      var _loc2_ = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      var _loc3_ = _loc2_.MsgMng;
      this.costCard_num = Number(this.sliders_arr[this.current_num].cost);
      var _loc4_;
      if(_loc2_.User.getBalance() < this.costCard_num)
      {
         _loc4_ = _loc3_.getMsgById("mart_sor",[_loc3_.getMsgById("coins")]);
         _loc2_.popupMng_mc.openPopup("small",_loc4_,0);
         this.nomoney_bln = true;
         return undefined;
      }
      _loc2_.User.changeBalance(- this.costCard_num);
      this.alphaStep_num = 10;
      this.mail_mc._alpha = 0;
      this.mail_mc._visible = true;
      this.onEnterFrame = function()
      {
         this.pur_btn._alpha -= this.alphaStep_num;
         this.cash_mc._alpha -= this.alphaStep_num;
         this.left_btn._alpha -= this.alphaStep_num;
         this.right_btn._alpha -= this.alphaStep_num;
         if(this.pur_btn._alpha <= 0)
         {
            this.alphaStep_num = 0;
            this.mail_mc._alpha += 10;
         }
         if(this.mail_mc._alpha >= 100)
         {
            this.pur_btn._visible = false;
            this.cash_mc._visible = false;
            this.left_btn._visible = false;
            this.right_btn._visible = false;
            delete this.onEnterFrame;
         }
      };
   }
   function onSendClick(Void)
   {
      var _loc3_ = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      var _loc6_ = _loc3_.Format;
      var _loc4_ = _loc6_.formatMailAdress(this.mail_mc.inputMail_txt.text);
      if(_loc4_ == "")
      {
         return undefined;
      }
      this.send_sfx.playSound(1);
      this.mail_mc.inputMail_txt.text = _loc4_;
      Selection.setFocus(this.mail_mc.focus_txt);
      var _loc5_ = _loc3_.MsgMng;
      var _loc7_ = _loc3_.Comm;
      _loc7_.sendEmail(_loc4_,this.sliders_arr[this.current_num].url,_loc5_.getMsgById("mail_subj" + this.type_str),_loc5_.getMsgById("mail_body" + this.type_str),this.costCard_num);
      this.costCard_num = 0;
      _global.setTimeout(this._parent._parent,"clickOnClose",500);
   }
   function selectCard(__num)
   {
      this.root.cteateTempFocus();
      if(this.active_bln)
      {
         return undefined;
      }
      this.active_bln = true;
      this.change_sfx.playSound(1);
      var _loc6_ = this.sliders_arr.length;
      var _loc2_ = this.current_num + __num;
      if(_loc2_ < 0)
      {
         _loc2_ = _loc6_ - 1;
      }
      if(_loc2_ > _loc6_ - 1)
      {
         _loc2_ = 0;
      }
      var _loc5_ = this.container_mc["slide" + this.current_num.toString() + "_mc"];
      var _loc3_ = this.container_mc["slide" + _loc2_.toString() + "_mc"];
      _loc5_.width_num = - this.width_num * __num;
      _loc5_.step_num = 75 * __num;
      _loc3_._x = this.width_num * __num;
      _loc3_.width_num = 0;
      _loc3_.step_num = 75 * __num;
      _loc3_.owner = this;
      this.current_num = _loc2_;
      _loc5_.onEnterFrame = function()
      {
         this._x -= this.step_num;
         if(this._x == this.width_num)
         {
            this._x = this.width_num;
            delete this.onEnterFrame;
         }
      };
      _loc3_.onEnterFrame = function()
      {
         this._x -= this.step_num;
         if(this._x == this.width_num)
         {
            this._x = this.width_num;
            this.owner.onSelectSlide();
            delete this.onEnterFrame;
         }
      };
   }
   function onSelectSlide(Void)
   {
      this.cash_mc.coin_txt.text = this.sliders_arr[this.current_num].cost;
      this.active_bln = false;
   }
   function clickOnClose(Void)
   {
      if(this.nomoney_bln)
      {
         return undefined;
      }
      var _loc2_ = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      _loc2_.User.changeBalance(this.costCard_num);
   }
}
