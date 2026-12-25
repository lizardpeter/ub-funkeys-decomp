class CMainMenu extends MovieClip
{
   var back_btn;
   var createPlayer_btn;
   var create_str;
   var isActive;
   var loginPlayer_btn;
   var login_str;
   var music_mc;
   var options_btn;
   var options_str;
   var quit_btn;
   var quit_str;
   var root;
   var screen;
   var site_str;
   var story_btn;
   var story_str;
   var website_btn;
   function CMainMenu()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.init();
   }
   function init()
   {
      this.back_btn.useHandCursor = false;
      this.attachMovie("music_mc","music_mc",100);
      var _loc2_ = this.root.DataMng.getMusicData("intro");
      if(_loc2_ != null)
      {
         utils.storages.CStaticStorage.setData("IS_MAINMENU",true);
         this.music_mc.init(_loc2_.url);
         utils.storages.CStaticStorage.setData("IS_MAINMENU",false);
      }
      utils.storages.CStaticStorage.setData("ZONE_ID","");
      this.create_str = this.root.MsgMng.getMsgById("label_mm_create");
      this.login_str = this.root.MsgMng.getMsgById("label_mm_login");
      this.story_str = this.root.MsgMng.getMsgById("label_mm_story");
      this.site_str = this.root.MsgMng.getMsgById("label_mm_site");
      this.options_str = this.root.MsgMng.getMsgById("label_mm_options");
      this.quit_str = this.root.MsgMng.getMsgById("label_mm_quit");
      this.root.Comm.sendCloseIntro();
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      if(this.isActive)
      {
         this.music_mc.startMusic();
      }
      else
      {
         this.music_mc.setVolume(0);
      }
   }
   function clickOnCreatePlayer(Void)
   {
      this.playPopUpSFX();
      if(this.root.UserList._aUsers.length <= 8)
      {
         this.root.User.bHasProfile = false;
         if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
         {
            this.root.popupMng_mc.openSmartPopup("web_registration",{playerData:{},okEvent:{},closeEvent:{owner:this.root.popupMng_mc,method:"openSmartPopup",args:["create_player",{}]}});
         }
         else
         {
            this.root.popupMng_mc.openSmartPopup("create_player",{});
         }
      }
      else
      {
         this.root.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("mm_max_player"),5);
      }
   }
   function clickOnLogin(Void)
   {
      this.playClickSFX();
      if(this.root.UserList._aUsers.length <= 1)
      {
         this.clickOnCreatePlayer();
      }
      else
      {
         this.root.User.bHasProfile = true;
         this.root.popupMng_mc.openSmartPopup("login_player",{});
         this.playPopUpSFX();
      }
   }
   function clickOnOptions(Void)
   {
      this.playPopUpSFX();
      this.root.popupMng_mc.openSmartPopup("game_options",{});
   }
   function clickOnStory(Void)
   {
      this.root.popupMng_mc.openStoryPopup();
   }
   function clickOnWebsite(Void)
   {
      this.playClickSFX();
      var _loc2_ = this.root.MsgMng.getMsgById("web_site");
      if(_loc2_ == null || _loc2_ == "")
      {
         _loc2_ = "http://www.ubfunkeys.com";
      }
      this.getURL(_loc2_,"_blank ");
   }
   function clickOnQuit(Void)
   {
      this.playClickSFX();
      this.root.Comm.sendRadicaClose();
   }
   function playPopUpSFX(Void)
   {
      this.root.popupMng_mc.playPopUpSFX();
   }
   function playClickSFX(Void)
   {
      this.root.popupMng_mc.playClickSFX();
   }
   function setMusicVolume(__n)
   {
      this.music_mc.setVolume(__n);
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      switch(__btn)
      {
         case this.createPlayer_btn:
            __txt.text = this.create_str;
            break;
         case this.loginPlayer_btn:
            __txt.text = this.login_str;
            break;
         case this.story_btn:
            __txt.text = this.story_str;
            break;
         case this.website_btn:
            __txt.text = this.site_str;
            break;
         case this.options_btn:
            __txt.text = this.options_str;
            break;
         case this.quit_btn:
            __txt.text = this.quit_str;
      }
      var _loc3_ = __txt.getTextFormat();
      _loc3_.font = "DefFont_bi";
      __txt.setTextFormat(_loc3_);
      __txt.embedFonts = true;
   }
   function onCloseScreen(Void)
   {
      utils.storages.CStaticStorage.setData("IS_MAINMENU",false);
   }
}
