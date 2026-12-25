class controls.cellRenderer.CBuddyListCell extends mx.core.UIComponent
{
   var _mcChatBoard;
   var _mcOwner;
   var _mcRoot;
   var _mcToolBar;
   var _parent;
   var buddyStatus_mc;
   var cellphone_mc;
   var data_obj;
   var dubbleClickInt_num;
   var dubbleClick_bln;
   var getCellIndex;
   var name_txt;
   var select_btn;
   var select_mc;
   function CBuddyListCell()
   {
      super();
   }
   function createChildren()
   {
      this._mcRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._mcToolBar = this._mcRoot.toolBar_mc;
      this._mcChatBoard = this._mcToolBar.chatMng_mc.chatBoard_mc;
      this._mcOwner = this._parent._parent._parent._parent;
      this.delDubbleClick();
      this.select_mc._visible = false;
      this.buddyStatus_mc._visible = false;
      this.select_btn.enabled = false;
      this.select_btn.useHandCursor = false;
      this.select_btn.onPress = utils.delegate.DelegateX.create(this,this.onBtnClick);
      this.select_btn.onRollOut = utils.delegate.DelegateX.create(this,this.onBtnRollOut);
      this.select_btn.onRollOver = utils.delegate.DelegateX.create(this,this.onBtnRollOver);
      this.name_txt.text = "";
      var _loc2_ = this.name_txt.getTextFormat();
      _loc2_.font = "DefFont_b";
      this.name_txt.setTextFormat(_loc2_);
      this.name_txt.setNewTextFormat(_loc2_);
      this.name_txt.embedFonts = true;
   }
   function setValue(suggested, __item)
   {
      var _loc3_;
      var _loc2_;
      if(__item.id == null)
      {
         this.delDubbleClick();
         this.name_txt.text = "";
         this.buddyStatus_mc._visible = false;
         this.select_btn.enabled = false;
         this.data_obj = null;
         this.select_mc._visible = false;
         this.cellphone_mc._visible = false;
      }
      else
      {
         this.data_obj = __item;
         this.name_txt.text = __item.name.toUpperCase();
         this.name_txt.textColor = Number(__item.online) != 0 ? 16777215 : 8421504;
         if(this.name_txt.textWidth > this.name_txt._width - 10)
         {
            this.name_txt.text += "...";
            _loc3_ = this.name_txt.textWidth;
            _loc2_ = _loc3_;
            while(_loc2_ >= 169)
            {
               if(this.name_txt.textWidth <= this.name_txt._width - 10)
               {
                  break;
               }
               this.name_txt.text = this.name_txt.text.substring(this.name_txt.text.length - 4,0) + "...";
               _loc2_ = _loc2_ - 1;
            }
         }
         this.buddyStatus_mc._visible = Boolean(Number(__item.online));
         this.buddyStatus_mc.gotoAndStop(parseInt(__item.status) + 1);
         this.cellphone_mc._visible = Boolean(Number(__item.ph));
         this.cellphone_mc._x = this.name_txt._x + this.name_txt.textWidth + 10;
         this.select_btn.enabled = true;
      }
   }
   function onBtnClick(Void)
   {
      CLogger.trace("CBuddyListCell::onBtnClick: owner=" + this._mcOwner);
      var _loc3_;
      if(this.dubbleClick_bln && this._mcOwner == this._mcToolBar.chatMng_mc.buddiesList_mc)
      {
         _loc3_ = this._mcChatBoard.getTab(this.data_obj.id);
         if(_loc3_ != null)
         {
            this._mcChatBoard.setActiveTab(_loc3_);
         }
         else if(this.data_obj.online == "0")
         {
            this._mcToolBar.showMessage(this._mcRoot.MsgMng.getMsgById("online_status_" + this.data_obj.online,[this.data_obj.name]));
         }
         else if(this.data_obj.status == "1" || this.data_obj.status == "2" || this.data_obj.status == "4")
         {
            this._mcToolBar.showMessage(this._mcRoot.MsgMng.getMsgById("buddy_status_" + this.data_obj.status,[this.data_obj.name]));
         }
         else if(this.data_obj.ph == "0")
         {
            this._mcToolBar.showMessage(this._mcRoot.MsgMng.getMsgById("buddy_no_cphone",[this.data_obj.name]));
         }
         else if(this._mcOwner.checkFChatAccess())
         {
            this._mcChatBoard.addTab("f",this.data_obj.name,this.data_obj.id);
         }
         else
         {
            this._mcToolBar.showMessage(this._mcRoot.MsgMng.getMsgById("fchat_alert"));
         }
         this.delDubbleClick();
         return undefined;
      }
      this.dubbleClickInt_num = _global.setTimeout(this,"delDubbleClick",300);
      this.dubbleClick_bln = true;
      this._mcOwner.onSelectPlayer(this.getCellIndex().itemIndex);
   }
   function onBtnRollOver(Void)
   {
      if(this.data_obj.online == "0")
      {
         this._mcToolBar.showMessage(this._mcRoot.MsgMng.getMsgById("online_status_" + this.data_obj.online,[this.data_obj.name]));
      }
      else
      {
         this._mcToolBar.showMessage(this._mcRoot.MsgMng.getMsgById("buddy_status_" + this.data_obj.status,[this.data_obj.name]));
      }
   }
   function onBtnRollOut(Void)
   {
      this._mcToolBar.showMessage("");
   }
   function delDubbleClick()
   {
      this.dubbleClick_bln = false;
      _global.clearTimeout(this.dubbleClickInt_num);
      this.dubbleClickInt_num = null;
   }
}
