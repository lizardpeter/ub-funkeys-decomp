class CMainMenu extends MovieClip
{
   var back_btn;
   var createPlayer_mc;
   var incorrect_mc;
   var isActive;
   var music_mc;
   var objDataSet;
   var options_mc;
   var promoCode_obj;
   var root;
   var screen;
   function CMainMenu()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.root.Comm.loadData("system","promocodes");
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.init();
   }
   function init()
   {
      this.back_btn.useHandCursor = false;
      this.attachMovie("music_mc","music_mc",100);
      var _loc2_ = this.objDataSet.getMusicData("intro");
      if(_loc2_ != undefined)
      {
         utils.storages.CStaticStorage.setData("IS_MAINMENU",true);
         this.music_mc.init(_loc2_.url);
         utils.storages.CStaticStorage.setData("IS_MAINMENU",false);
      }
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      if(this.isActive == true)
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
      this.playClickSFX();
      var _loc2_;
      if(this.root.users_array.length <= 8)
      {
         this.attachMovie("createPlayer_mc","createPlayer_mc",this.getNextHighestDepth() > 0 ? this.getNextHighestDepth() : 1);
         this.playPopUpSFX();
      }
      else
      {
         _loc2_ = this.root.MsgMng.getMsgById("mm_max_player");
         this.showAlert(!(_loc2_ == null || _loc2_ == "") ? _loc2_ : "You can\'t create more players!",5);
      }
   }
   function clickOnLogin(Void)
   {
      this.playClickSFX();
      if(this.root.users_array.length == 1)
      {
         this.clickOnCreatePlayer();
      }
      else
      {
         this.attachMovie("loginPlayer_mc","loginPlayer_mc",this.getNextHighestDepth() > 0 ? this.getNextHighestDepth() : 1);
         this.playPopUpSFX();
      }
   }
   function clickOnOptions(Void)
   {
      this.playClickSFX();
      this.attachMovie("options_mc","options_mc",this.getNextHighestDepth() > 0 ? this.getNextHighestDepth() : 1);
      this.playPopUpSFX();
   }
   function clickOnStory(Void)
   {
      this.playClickSFX();
      this.root.popupMng_mc.openMilestonePopup("1",null,this,"setActive",true);
   }
   function clickOnWebsite(Void)
   {
      this.playClickSFX();
      this.getURL("http://www.ubfunkeys.com","_blank ");
   }
   function clickOnQuit(Void)
   {
      this.playClickSFX();
      this.root.onQuitGameClick();
   }
   function updateOptions(__update, __screen, __code)
   {
      var _loc2_ = false;
      var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"fullscreen",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"checkupdate",true);
      if(__update != undefined && __update != Number(utils.storages.CStaticStorage.getData("OPTIONS_CHECKUPDATE")))
      {
         utils.storages.CStaticStorage.setData("OPTIONS_CHECKUPDATE",__update);
         _loc7_.attributes.value = __update;
         _loc2_ = true;
      }
      if(__screen != undefined && __screen != Number(utils.storages.CStaticStorage.getData("OPTIONS_FULLSCREEN")))
      {
         utils.storages.CStaticStorage.setData("OPTIONS_FULLSCREEN",__screen);
         _loc8_.attributes.value = __screen;
         this.root.Comm.sendFullScreen(__screen);
         fscommand("fullscreen",true);
         _loc2_ = true;
      }
      if(__code != undefined && __code != "")
      {
         _loc2_ = this.checkPromocode(__code,_loc3_);
      }
      if(_loc2_ == true)
      {
         this.root.Comm.saveOptions(_loc3_);
      }
      this.options_mc.removeMovieClip();
   }
   function checkPromocode(__code, __options_xml)
   {
      if(this.promoCode_obj == null)
      {
         this.promoCode_obj = utils.storages.promoCodes.CPromoCodes(utils.storages.CStaticStorage.getData("PROMOCODES_DATA"));
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(__options_xml,"promocodes",true);
      if(_loc6_ == null)
      {
         _loc6_ = this.root.User.addNewNode(__options_xml,"promocodes");
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"promocode",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(__code.toLowerCase() == _loc3_[_loc2_].attributes.value.toLowerCase())
         {
            this.showAlert("mm_o_pc_used");
            return false;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc7_ = this.promoCode_obj.checkCode(__code);
      if(_loc7_ == null)
      {
         this.showAlert("mm_o_pc_invd");
         return false;
      }
      if(this.checkPromocodeType(_loc7_))
      {
         _loc6_.appendChild(_loc7_);
         this.showAlert("mm_o_pc_ok");
         return true;
      }
      this.showAlert("mm_o_pc_up");
      return false;
   }
   function checkPromocodeType(__xml)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(__xml,"item",true);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"value","");
         if(_loc2_ == "*")
         {
            return true;
         }
         if(_loc2_ == "")
         {
            return false;
         }
         if(this.objDataSet.getStaffDataByIndex(_loc2_) == null)
         {
            return false;
         }
         _loc3_ = _loc3_ + 1;
      }
      return true;
   }
   function showAlert(__msg, __time)
   {
      var _loc2_ = this.root.MsgMng.getMsgById(__msg);
      if(_loc2_ == null || _loc2_ == "")
      {
         return undefined;
      }
      this.root.popupMng_mc.openPopup("small",_loc2_,__time);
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
   function checkCreateUser(name_txt, password1_txt, password2_txt, hintQ_txt, hintA_txt)
   {
      this.playClickSFX();
      if(!this.root.Format.checkNaughty(name_txt))
      {
         return undefined;
      }
      if(!this.root.Format.checkNaughty(password1_txt))
      {
         return undefined;
      }
      if(!this.root.Format.checkNaughty(hintQ_txt))
      {
         return undefined;
      }
      if(!this.root.Format.checkNaughty(hintA_txt))
      {
         return undefined;
      }
      var _loc2_ = name_txt.text;
      var _loc3_ = password1_txt.text;
      var _loc7_ = password2_txt.text;
      var _loc8_ = true;
      var _loc12_ = hintQ_txt.text;
      var _loc11_ = hintA_txt.text;
      if(_loc2_ == "")
      {
         this.showAlert("mm_c_name_e",5);
         Selection.setFocus("name_txt");
         return undefined;
      }
      if(this.checkUserName(_loc2_) == false)
      {
         this.showAlert("mm_c_name_t",5);
         name_txt.text = "";
         Selection.setFocus("name_txt");
         return undefined;
      }
      if(_loc3_ == "")
      {
         this.showAlert("mm_c_pass1",5);
         password1_txt.text = "";
         password2_txt.text = "";
         Selection.setFocus("password1_txt");
         return undefined;
      }
      if(_loc3_.toLowerCase() != _loc7_.toLowerCase())
      {
         this.showAlert("mm_c_pass2",5);
         password1_txt.text = "";
         password2_txt.text = "";
         Selection.setFocus("password2_txt");
         return undefined;
      }
      if(hintQ_txt.text.length < 1)
      {
         this.showAlert("mm_c_hq",5);
         Selection.setFocus("hintQ_txt");
         return undefined;
      }
      if(hintA_txt.text.length < 1)
      {
         this.showAlert("mm_c_ha",5);
         Selection.setFocus("hintA_txt");
         return undefined;
      }
      if(this.createUser(_loc2_,_loc3_,_loc8_,hintQ_txt.text,hintA_txt.text))
      {
         this.createPlayer_mc.removeMovieClip();
      }
      else
      {
         this.showAlert("mm_c_error",5);
      }
   }
   function createUser(__name, __pwd, __save, __hintQ, __hintA)
   {
      var _loc4_ = !isNaN(Number(__save)) ? Number(__save) : 1;
      this.root.Comm.createPlayer(__name,__pwd,_loc4_,__hintQ,__hintA);
      var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_PROFILE_XML",""));
      _loc2_.attributes.name = __name;
      _loc2_.attributes.password = __pwd;
      _loc2_.attributes.savepassword = __save;
      this.root.Comm.saveData(__name,"profile",_loc2_);
      utils.storages.CStaticStorage.setData("USER_PROFILE_XML",_loc2_);
      this.root.users_array.addItem({label:__name,data:{name:__name,password:__pwd,savepassword:_loc4_,hintQ:__hintQ,hintA:__hintA}});
      var _loc7_ = {name:__name,pwd:__pwd,save:Boolean(_loc4_)};
      this.root.popupMng_mc.openMilestonePopup("1",null,this,"checkLogin",_loc7_);
      return true;
   }
   function checkLogin(__login)
   {
      CLogger.trace("Main::checkLogin: " + __login.name + " " + __login.pwd);
      var _loc4_ = this.root.users_array.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         if(__login.name.toLowerCase() == this.root.users_array[_loc3_].data.name.toLowerCase())
         {
            if(__login.pwd.toLowerCase() == this.root.users_array[_loc3_].data.password.toLowerCase())
            {
               this.root.users_array[_loc3_].data.savepassword = __login.save;
               this.root.Comm.loginPlayer(__login.name,__login.pwd,Number(__login.save));
               this.root.User.setName(__login.name);
               this.root.User.setPwd(__login.pwd);
               this.root.Comm.loadData(__login.name,"profile");
               return true;
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      return false;
   }
   function checkUserName(__name)
   {
      var _loc3_ = this.root.users_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(__name.toLowerCase() == this.root.users_array[_loc2_].data.name.toLowerCase())
         {
            return false;
         }
         _loc2_ = _loc2_ + 1;
      }
      return true;
   }
   function showHitAnswer(__name)
   {
      this.playClickSFX();
      var _loc2_ = this.getCurrentUserByName(__name);
      this.attachMovie("incorrect_mc","incorrect_mc",this.getNextHighestDepth() > 0 ? this.getNextHighestDepth() : 10);
      var _loc3_ = this.root.MsgMng.getMsgById("mm_l_pass");
      if(_loc3_ != "undefined")
      {
         this.incorrect_mc.mes_txt.text = _loc3_;
      }
      if(_loc2_.hintQ != null)
      {
         this.incorrect_mc.hintQ_txt.text = _loc2_.hintQ + "?";
      }
      this.incorrect_mc.hintA = _loc2_.hintA;
      this.incorrect_mc.pass = _loc2_.password;
   }
   function checkHitAnswer(Void)
   {
      this.playClickSFX();
      this.root.Format.noSpaces(this.incorrect_mc.hintA_txt);
      var _loc2_;
      if(this.incorrect_mc.hintA_txt.text == this.incorrect_mc.hintA)
      {
         this.incorrect_mc.password_txt.text = this.incorrect_mc.pass;
         this.incorrect_mc.ok_btn.enabled = false;
         this.incorrect_mc.hintA_txt.selectable = false;
         this.root.cteateTempFocus();
         _loc2_ = this.root.MsgMng.getMsgById("mm_ha_ok");
      }
      else
      {
         _loc2_ = this.root.MsgMng.getMsgById("mm_ha_error");
      }
      if(_loc2_ != "undefined")
      {
         this.incorrect_mc.mes_txt.text = _loc2_;
      }
   }
   function getCurrentUserByName(__name)
   {
      var _loc3_ = this.root.users_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(__name.toLowerCase() == this.root.users_array[_loc2_].data.name.toLowerCase())
         {
            return this.root.users_array[_loc2_].data;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setPromoCode(__xml)
   {
      this.promoCode_obj = new utils.storages.promoCodes.CPromoCodes(__xml);
   }
}
