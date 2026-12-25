class controls.popup.update.CUpdatePopUp extends MovieClip
{
   var container_mc;
   var message_cls;
   var nameVersion_str;
   var newVersion_str;
   var oldVersion_str;
   var onEnterFrame;
   var root;
   var sizeVersion_str;
   var timeVersion_str;
   function CUpdatePopUp()
   {
      super();
      this.root = this._parent;
      this.message_cls = this.root.MsgMng;
      this.container_mc = this.createEmptyMovieClip("container_mc",1);
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "update_popup.swf");
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            _global.setTimeout(this,"init",100);
            this.onEnterFrame = null;
         }
      };
   }
   function init(Void)
   {
      this.updateLoader(0,"");
      this.hideLoader();
   }
   function setData(__oldV, __newV, __nameV, __sizeV)
   {
      this.oldVersion_str = !(__oldV == null || __oldV == "") ? __oldV : "1.0";
      this.newVersion_str = __newV;
      this.nameVersion_str = __nameV;
      this.sizeVersion_str = String(Math.floor(__sizeV / 1024 / 1024));
      this.timeVersion_str = String(Math.floor(__sizeV / 1024 / 64 / 60));
      this.container_mc.gotoAndStop("question");
   }
   function updateLoader(__percent, __name)
   {
      var _loc2_ = this.container_mc.loading;
      if(!_loc2_._visible)
      {
         _loc2_._visible = true;
      }
      _loc2_.line._xscale = Number(__percent);
      _loc2_.name_txt.text = __name != null ? __name : "";
      _loc2_.percent_txt.text = __percent.toString() + "%";
   }
   function hideLoader()
   {
      this.container_mc.loading._visible = false;
   }
   function onCloseClick(Void)
   {
      this.root.Comm.sendCancelCheckUpdate();
      this.root.onCloseUpdate();
   }
   function onCloseDownloadClick(Void)
   {
      this.root.Comm.sendCancelUpdate();
      this.root.onCloseUpdate();
   }
   function onYesClick(Void)
   {
      this.root.Comm.sendLoadUpdate();
      this.container_mc.gotoAndStop("download");
   }
   function onNoClick(Void)
   {
      this.root.Comm.sendCancelUpdate();
      this.root.onCloseUpdate();
   }
   function onOkClick(Void)
   {
      this.root.setUpdateDate();
      this.root.User.saveUpdate4Stats();
      this.root.Comm.sendRadicaClose();
   }
   function playGame(__id)
   {
      var _loc5_ = this.root.DataMng.getGameData(__id).xmlData;
      this.root.screenMng_mc.openNewScreen("game",{id:__id,mode:"0"});
      this._visible = false;
   }
   function complitDownload(Void)
   {
      this.container_mc.gotoAndStop("end");
      if(!this._visible)
      {
         this.root.popupMng_mc.openPopup("small",this.message_cls.getMsgById("update_down_success"),10);
      }
   }
   function getMessage(__type, __txt)
   {
      var _loc2_ = "";
      if(__type == "question")
      {
         _loc2_ = this.message_cls.getMsgById("update_window_question",[this.oldVersion_str,this.newVersion_str,this.nameVersion_str,this.sizeVersion_str,this.timeVersion_str,this.nameVersion_str]);
      }
      else if(__type == "download1")
      {
         _loc2_ = this.message_cls.getMsgById("update_window_download1",[this.nameVersion_str,this.sizeVersion_str]);
      }
      else if(__type == "end")
      {
         _loc2_ = this.message_cls.getMsgById("update_window_end",[this.newVersion_str]);
      }
      else if(__type == "game_1")
      {
         _loc2_ = this.message_cls.getMsgById("game_9");
      }
      else if(__type == "game_2")
      {
         _loc2_ = this.message_cls.getMsgById("game_4");
      }
      else
      {
         _loc2_ = this.message_cls.getMsgById("update_window_" + __type);
      }
      return _loc2_.toUpperCase();
   }
}
