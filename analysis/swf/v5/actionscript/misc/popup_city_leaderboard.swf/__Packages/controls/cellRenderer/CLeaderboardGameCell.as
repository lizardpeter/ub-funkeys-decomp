class controls.cellRenderer.CLeaderboardGameCell extends mx.core.UIComponent
{
   var _mcChatBoard;
   var _mcOwner;
   var _mcRoot;
   var _mcToolBar;
   var _parent;
   var _visible;
   var _y;
   var cnt_txt;
   var cont_mc;
   var data_obj;
   var getCellIndex;
   var name_txt;
   var onEnterFrame;
   var pos_txt;
   var prev_mc;
   var select_btn;
   var select_mc;
   function CLeaderboardGameCell()
   {
      super();
   }
   function createChildren()
   {
      this._mcRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._mcToolBar = this._mcRoot.toolBar_mc;
      this._mcChatBoard = this._mcToolBar.chatMng_mc.chatBoard_mc;
      this._mcOwner = this._parent._parent._parent._parent;
      this.pos_txt.text = this.name_txt.text = this.cnt_txt.text = "";
      this.select_mc._visible = false;
   }
   function setValue(suggested, __item)
   {
      if(__item.id == null)
      {
         this.pos_txt.text = this.name_txt.text = this.cnt_txt.text = "";
         this.select_btn.enabled = false;
         this.data_obj = null;
         this.select_mc._visible = false;
         this.prev_mc._x = 70;
         this.prev_mc._y = 0;
         this.prev_mc.cont_mc.removeMovieClip();
         this.prev_mc._visible = false;
      }
      else
      {
         this.data_obj = __item;
         this.prev_mc._x = 70;
         this.prev_mc._y = 0;
         this.prev_mc.createEmptyMovieClip("cont_mc",1).loadMovie(utils.storages.CStaticStorage.getData("PATH_MISC").toString() + __item.url);
         this.prev_mc.onEnterFrame = function()
         {
            if(this.cont_mc.getBytesLoaded() == this.cont_mc.getBytesTotal() && this.cont_mc._width > 0)
            {
               this.cont_mc._x = (- this.cont_mc._width) * 0.5;
               this._y = (59 - this.cont_mc._height) / 2;
               this._visible = true;
               delete this.onEnterFrame;
            }
         };
         this.setMessages(this.pos_txt,(this.getCellIndex().itemIndex + 1).toString() + ".");
         this.setMessages(this.name_txt,__item.name.toUpperCase());
         this.setMessages(this.cnt_txt,String(__item.cnt).toUpperCase());
         this.select_btn.enabled = false;
      }
   }
   function onBtnClick(Void)
   {
   }
   function onBtnRollOver(Void)
   {
   }
   function onBtnRollOut(Void)
   {
      this._mcToolBar.showMessage("");
   }
   function setMessages(__txt, __str)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      __txt.text = __str;
   }
}
