class controls.popup.CRCCarPopUp extends CPopup
{
   var _parent;
   var car_index;
   var coins;
   var container_mc;
   var content_mc;
   var message_cl;
   var onEnterFrame;
   var owner;
   var root;
   var saved_frame;
   var startT;
   var timer;
   var totalT;
   var zone_mc;
   var nCost = 5;
   var car_colors_array = new Array("yellow","blue","pink","green");
   function CRCCarPopUp(Void)
   {
      super();
      this.message_cl = this.root.MsgMng;
      this.timer = 0;
      this.coins = 0;
      this.totalT = 0;
      this.startT = 0;
      this.car_index = 0;
      this.loadContent();
      this.onEnterFrame = function()
      {
         if(this.content_mc.getBytesTotal() == this.content_mc.getBytesLoaded() && this.content_mc._width > 0)
         {
            this.initControls();
            this.onEnterFrame = null;
         }
      };
   }
   function loadContent(Void)
   {
      this.content_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "rccar_popup.swf");
   }
   function initControls(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("dis_rccar_1");
      var _loc3_ = this.message_cl.getMsgById("dis_rccar_2");
      this.content_mc.popup_mc.close_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnClose);
      this.content_mc.popup_mc.ok_btn.onRelease = mx.utils.Delegate.create(this,this.startRCCar);
      this.content_mc.popup_mc.ok_btn.enabled = false;
      this.content_mc.popup_mc.left_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnPrevCar);
      if(_loc2_ != null)
      {
         this.content_mc.popup_mc.left_btn.addHint(_loc2_);
      }
      this.content_mc.popup_mc.right_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnNextCar);
      if(_loc2_ != null)
      {
         this.content_mc.popup_mc.right_btn.addHint(_loc2_);
      }
      this.content_mc.popup_mc.coins_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnAddCoins);
      if(_loc3_ != null)
      {
         this.content_mc.popup_mc.coins_btn.addHint(_loc3_);
      }
      this.selectCar();
   }
   function setCoins(__n)
   {
      this.coins = __n;
      this.content_mc.popup_mc.pay_meter_mc.gotoAndStop(this.coins + 1);
      if(this.coins == 0)
      {
         this.content_mc.popup_mc.dis_go_mc._visible = true;
         this.content_mc.popup_mc.ok_btn.enabled = false;
      }
      else
      {
         this.content_mc.popup_mc.dis_go_mc._visible = false;
         this.content_mc.popup_mc.ok_btn.enabled = true;
      }
      this.timer = 60 * this.coins;
      this.showTimer(this.content_mc.popup_mc.timer_mc,this.timer);
   }
   function getCoins(Void)
   {
      return this.coins;
   }
   function showTimer(__mc, __t)
   {
      var _loc3_ = "00";
      var _loc4_ = "00";
      var _loc1_;
      var _loc2_;
      if(__t > 0)
      {
         _loc1_ = Math.floor(__t / 60);
         _loc2_ = __t % 60;
         _loc3_ = _loc1_ >= 10 ? String(_loc1_) : "0" + String(_loc1_);
         _loc4_ = _loc2_ >= 10 ? String(_loc2_) : "0" + String(_loc2_);
      }
      __mc._txt.text = _loc3_ + ":" + _loc4_;
   }
   function startTimer(Void)
   {
      this.content_mc.popup_mc.timer_mc.totalT = this.timer;
      this.content_mc.popup_mc.timer_mc.startT = getTimer();
      this.content_mc.popup_mc.timer_mc.onEnterFrame = function()
      {
         var _loc3_ = getTimer();
         var _loc2_ = this.totalT - Math.round((_loc3_ - this.startT) / 1000);
         this._parent._parent._parent.showTimer(this,_loc2_);
         if(_loc2_ <= 0)
         {
            this._parent._parent._parent.stopRCCar();
            this.onEnterFrame = null;
         }
      };
   }
   function clickOnAddCoins(Void)
   {
      Selection.setFocus(this.content_mc.popup_mc.coins_btn);
      this.owner.playClickSFX();
      if(this.coins == 13 || this.zone_mc.root.User.getBalance() <= this.coins * this.nCost)
      {
         this.setCoins(0);
      }
      else
      {
         this.setCoins(this.coins + 1);
      }
   }
   function clickOnNextCar(Void)
   {
      Selection.setFocus(this.content_mc.popup_mc.right_btn);
      this.owner.playClickSFX();
      this.car_index = this.car_index + 1;
      if(this.car_index >= this.car_colors_array.length)
      {
         this.car_index = 0;
      }
      this.selectCar();
   }
   function clickOnPrevCar(Void)
   {
      Selection.setFocus(this.content_mc.popup_mc.left_btn);
      this.owner.playClickSFX();
      this.car_index = this.car_index - 1;
      if(this.car_index < 0)
      {
         this.car_index = this.car_colors_array.length - 1;
      }
      this.selectCar();
   }
   function selectCar()
   {
      this.content_mc.popup_mc.car_mc.saved_frame = this.content_mc.popup_mc.car_mc.container_mc._currentframe;
      this.content_mc.popup_mc.car_mc.container_mc.removeMovieClip();
      this.content_mc.popup_mc.car_mc.createEmptyMovieClip("container_mc",1);
      this.content_mc.popup_mc.car_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            if(this.saved_frame != null)
            {
               this.container_mc.gotoAndPlay(this.saved_frame);
            }
            else
            {
               this.container_mc.gotoAndPlay(1);
            }
            this.onEnterFrame = null;
         }
      };
      this.content_mc.popup_mc.car_mc.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_ZONE","")) + "rc_car_" + this.car_colors_array[this.car_index] + ".swf");
   }
   function startRCCar(Void)
   {
      CLogger.trace("CRCCarPopUp::startRCCar: " + this.timer + " " + this.coins);
      this.owner.playClickSFX();
      var _loc3_;
      if(this.zone_mc.root.User.getBalance() < this.coins * this.nCost)
      {
         _loc3_ = this.message_cl.getMsgById("no_coins");
         this.zone_mc.root.toolBar_mc.showMessage(_loc3_);
         this.owner.closePopup(this);
         return undefined;
      }
      this.zone_mc.root.User.changeBalance(-1 * this.coins * this.nCost,"coins");
      this.zone_mc.startRCCar(this.timer,this.car_colors_array[this.car_index]);
      this.content_mc.popup_mc.gotoAndStop("pult");
      _global.setTimeout(this,"startTimer",100);
   }
   function stopRCCar(Void)
   {
      CLogger.trace("CRCCarPopUp::stopRCCar: ");
      this.zone_mc.stopRCCar();
      this.owner.closePopup(this);
   }
   function clickOnExit(Void)
   {
      CLogger.trace("CRCCarPopUp::clickOnExit: ");
      this.stopRCCar();
   }
}
