class CParser
{
   var enabled;
   var nInterval;
   var owner;
   function CParser(__owner)
   {
      this.owner = __owner;
      this.init();
   }
   function init(Void)
   {
      this.nInterval = 50;
      this.enabled = true;
      if(this.nInterval > 0)
      {
         _global.setTimeout(this,"parseNext",this.nInterval);
      }
   }
   function parseNext(Void)
   {
      _global.setTimeout(this,"parseNext",this.nInterval);
      var _loc3_;
      if(this.owner.messages_array.length > 0 && this.enabled == true)
      {
         _loc3_ = this.owner.messages_array.shift();
         this.preParser(_loc3_);
      }
   }
   function preParser(__doc)
   {
      var _loc6_ = __doc.childNodes.length;
      var _loc4_ = 0;
      var _loc3_;
      var _loc5_;
      while(_loc4_ < _loc6_)
      {
         _loc3_ = __doc.childNodes[_loc4_];
         _loc5_ = _loc3_.nodeName.toLowerCase();
         switch(_loc5_)
         {
            case "commands":
               this.preParser(_loc3_);
               break;
            case "netcommands":
               this.owner.setInstId(_loc3_.attributes.installationid);
               this.owner.User.setUserId(_loc3_.attributes.userid);
               this.preParser(_loc3_);
               break;
            case "load":
               this.parseLoad(_loc3_);
               break;
            case "save":
               this.parseSave(_loc3_);
               break;
            case "create":
               this.parseCreate(_loc3_);
               break;
            case "opendialog":
               this.parseOpenDialog(_loc3_);
               break;
            case "radicaclose":
               this.owner.User.forceSaveProfile();
               _global.setTimeout(this.owner.Comm,"sendRadicaClose",200);
               break;
            case "bitybyte":
               this.parseBittyByte(_loc3_);
               break;
            case "rightclick":
               this.parseRightClick(_loc3_);
               break;
            case "checkupdate":
               this.parseCheckUpdate(_loc3_);
               break;
            case "loadupdate":
               this.parseLoadUpdate(_loc3_);
               break;
            case "progress":
               this.parseProgress(_loc3_);
               break;
            case "registercrib":
               this.parseRegisterCrib(_loc3_);
               break;
            case "savecrib":
               this.parseSaveCrib(_loc3_);
               break;
            case "loadcrib":
               this.parseLoadCrib(_loc3_);
               break;
            case "statistics":
               this.parseStatistics(_loc3_);
               break;
            case "error":
               this.parseError(_loc3_);
               break;
            case "ping":
               this.parsePing(_loc3_);
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function parseLoad(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "load")
      {
         return undefined;
      }
      var _loc4_ = __doc.attributes.name;
      var _loc19_ = __doc.attributes.section;
      var _loc17_ = parseInt(__doc.attributes.result);
      var _loc18_ = __doc.attributes.reason;
      if(_loc17_ != 0)
      {
         return undefined;
      }
      var _loc16_ = __doc.childNodes.length;
      var _loc8_ = 0;
      var _loc3_;
      var _loc14_;
      var _loc10_;
      var _loc7_;
      var _loc12_;
      var _loc6_;
      var _loc5_;
      var _loc13_;
      var _loc9_;
      var _loc11_;
      while(_loc8_ < _loc16_)
      {
         _loc3_ = __doc.childNodes[_loc8_];
         _loc14_ = _loc3_.nodeName.toLowerCase();
         switch(_loc14_)
         {
            case "game-data":
               utils.storages.CStaticStorage.setData("GAME_DATA",new utils.storages.dataSet.CDataSet(_loc3_));
               this.owner.User.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
               this.owner.MsgMng.init();
               this.owner.popupMng_mc.initSFX();
               this.owner.toolBar_mc.map_mc.init();
               this.owner.openMainMenu();
               _global.setTimeout(this.owner,"checkNewBitty",2000);
               break;
            case "users":
               this.parseUsers(_loc3_);
               break;
            case "bitty-crib":
               if(_loc4_ == "system")
               {
                  utils.storages.CStaticStorage.setData("GAME_CRIB_XML",_loc3_);
               }
               else
               {
                  utils.storages.CStaticStorage.setData("USER_CRIB_XML",_loc3_);
               }
               _loc10_ = this.owner.screenMng_mc.getScreenByName("crib_mc");
               if(_loc10_ != undefined)
               {
                  _loc10_.container.setData();
               }
               break;
            case "zone":
               _loc7_ = _loc3_.attributes.id;
               if(_loc4_ == "system")
               {
                  utils.storages.CStaticStorage.setData("GAME_" + _loc7_.toUpperCase() + "_XML",_loc3_);
               }
               else
               {
                  utils.storages.CStaticStorage.setData("USER_" + _loc7_.toUpperCase() + "_XML",_loc3_);
               }
               _loc12_ = this.owner.screenMng_mc.getScreenByName(_loc7_ + "_mc");
               if(_loc12_ != undefined)
               {
                  _loc12_.container.xmlData = _loc3_;
               }
               else
               {
                  this.owner.MainForm.zone_mc.container.xmlData = _loc3_;
               }
               break;
            case "profile":
               if(_loc4_ == "system")
               {
                  utils.storages.CStaticStorage.setData("GAME_PROFILE_XML",_loc3_);
               }
               else
               {
                  _loc6_ = _loc3_.attributes.name;
                  _loc5_ = _loc3_.attributes.password;
                  CLogger.trace("sName=" + _loc6_);
                  CLogger.trace("sPwd=" + _loc5_);
                  CLogger.trace("this.owner.User.getPwd =" + this.owner.User.getPwd());
                  if(_loc6_ != null && _loc6_.toLowerCase() == this.owner.User.getName().toLowerCase() && _loc5_ != null && _loc5_.toLowerCase() == this.owner.User.getPwd().toLowerCase())
                  {
                     utils.storages.CStaticStorage.setData("USER_PROFILE_XML",_loc3_);
                     this.owner.User.setData(_loc3_);
                     this.owner.toolBar_mc.setData(_loc3_);
                     _loc13_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"bitty-crib",true);
                     utils.storages.CStaticStorage.setData("USER_CRIB_XML",_loc13_);
                     _loc10_ = this.owner.screenMng_mc.getScreenByName("crib_mc");
                     if(_loc10_ != undefined)
                     {
                        _loc10_.container.setData();
                     }
                     _loc9_ = this.owner.screenMng_mc.getScreenByName("mainMenu_mc");
                     if(_loc9_ != undefined)
                     {
                        this.owner.showPromoCodePrize(_loc3_);
                     }
                     this.owner.startGame();
                  }
                  else
                  {
                     this.owner.popupMng_mc.openPopup("small","Incorrect profile.rdf file!",5);
                  }
               }
               break;
            case "options":
               if(_loc4_ == "system")
               {
                  utils.storages.CStaticStorage.setData("OPTIONS",_loc3_);
                  this.parseOptions(_loc3_);
               }
               break;
            case "bitty-station":
               if(_loc4_ == "system")
               {
                  utils.storages.CStaticStorage.setData("GAME_STATION_XML",_loc3_);
               }
               _loc11_ = this.owner.screenMng_mc.getScreenByName("station_mc");
               if(_loc11_ != undefined)
               {
                  _loc11_.container.xmlData = _loc3_;
               }
               break;
            case "promocodes":
               _loc9_ = this.owner.screenMng_mc.getScreenByName("mainMenu_mc");
               if(_loc9_ != undefined)
               {
                  _loc9_.container.mainMenu_mc.setPromoCode(_loc3_);
               }
               else
               {
                  utils.storages.CStaticStorage.setData("PROMOCODES_DATA",new utils.storages.promoCodes.CPromoCodes(_loc3_));
               }
               break;
            case "voc":
               this.owner.Format.initVoc(_loc3_);
         }
         _loc8_ = _loc8_ + 1;
      }
   }
   function parseSave(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "save")
      {
         return undefined;
      }
      var _loc3_ = __doc.attributes.name;
      var _loc5_ = __doc.attributes.section;
      var _loc2_ = parseInt(__doc.attributes.result);
      var _loc4_ = __doc.attributes.reason;
      if(_loc2_ != 0)
      {
         return undefined;
      }
   }
   function parseCreate(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "create")
      {
         return undefined;
      }
      var _loc2_ = parseInt(__doc.attributes.result);
      var _loc3_ = __doc.attributes.reason;
      if(_loc2_ != 0)
      {
         return undefined;
      }
   }
   function parseOpenDialog(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "opendialog")
      {
         return undefined;
      }
      var _loc4_ = parseInt(__doc.attributes.result);
      var _loc6_ = __doc.attributes.reason;
      var _loc7_ = __doc.attributes.type;
      var _loc3_ = __doc.attributes.loc;
      var _loc5_ = __doc.attributes.filename;
      switch(_loc3_)
      {
         case "item":
            _root.xmlOpenItem = __doc;
            break;
         case "icon":
            _root.xmlOpenIcon = __doc;
            break;
         case "zone":
            _root.xmlOpenZone = __doc;
            break;
         case "store":
            _root.xmlOpenBg = __doc;
            break;
         case "bitty":
            _root.xmlOpenBitty = __doc;
            break;
         case "object":
            _root.xmlOpenObject = __doc;
            break;
         case "game":
            _root.xmlOpenGame = __doc;
            break;
         case "game_p":
            _root.xmlOpenPrevGame = __doc;
            break;
         case "crib":
            _root.xmlOpenCribLayout = __doc;
            break;
         case "crib_i":
            _root.xmlOpenCribIcon = __doc;
      }
      if(_loc4_ != 0)
      {
         return undefined;
      }
   }
   function parseBittyByte(__doc)
   {
      CLogger.trace("__doc = " + __doc);
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "bitybyte")
      {
         return undefined;
      }
      var _loc3_ = __doc.attributes.id;
      var _loc2_ = _loc3_.substr(0,8);
      var _loc5_ = _loc3_.substr(8,8);
      utils.storages.CStaticStorage.setData("current_bitty",{mCode:_loc2_,bCode:_loc5_});
      this.owner.checkConnectHardware(_loc2_,_loc5_);
   }
   function parseRightClick(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "rightclick")
      {
         return undefined;
      }
      var _loc4_ = parseInt(__doc.attributes.x);
      var _loc3_ = parseInt(__doc.attributes.y);
      this.owner.screenMng_mc.dispatchRightClick({x:_loc4_,y:_loc3_});
   }
   function parseCheckUpdate(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "checkupdate")
      {
         return undefined;
      }
      this.owner.update_mc.updateLoader(100);
      var _loc4_ = parseInt(__doc.attributes.result);
      var _loc3_;
      switch(_loc4_)
      {
         case 0:
            this.owner.gCloseUpdate(__doc.attributes.reason);
            this.owner.endGameUpdate();
            this.owner.setUpdateDate();
            break;
         case 1:
            this.owner.gCloseUpdate(__doc.attributes.reason,"s");
            break;
         case 2:
            _loc3_ = this.owner.MsgMng.getMsgById("cu_2");
            if(_loc3_ == null || _loc3_ == "")
            {
               this.owner.gCheckingUpdate("New files have been found on the server. Downloading...");
            }
            else
            {
               this.owner.gCheckingUpdate(_loc3_);
            }
            this.owner.update_mc.hideLoader();
            this.owner.Comm.sendLoadUpdate();
            break;
         case 3:
            this.owner.gCloseUpdate(__doc.attributes.reason,"e");
         default:
            return;
      }
   }
   function parseProgress(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "progress")
      {
         return undefined;
      }
      var _loc3_ = parseInt(__doc.attributes.percent);
      if(this.owner.update_mc != null)
      {
         this.owner.update_mc.updateLoader(_loc3_);
      }
   }
   function parseLoadUpdate(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "loadupdate")
      {
         return undefined;
      }
      var _loc5_ = parseInt(__doc.attributes.result);
      var _loc3_;
      switch(_loc5_)
      {
         case 0:
            _loc3_ = this.owner.MsgMng.getMsgById("cu_3");
            if(_loc3_ == null || _loc3_ == "")
            {
               this.owner.gCheckingUpdate("I found something new! Hold on while I put it where it belongs...");
            }
            else
            {
               this.owner.gCheckingUpdate(_loc3_);
            }
            this.owner.setUpdateDate();
            this.owner.update_mc.updateLoader(100);
            this.owner.update_mc.loading._visible = false;
            _global.setTimeout(this.owner.Comm,"sendRadicaClose",10000);
            break;
         case 1:
            this.owner.gCloseUpdate(__doc.attributes.reason,"s");
         default:
            return;
      }
   }
   function parseOptions(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "options")
      {
         return undefined;
      }
      utils.storages.CStaticStorage.setData("OPTIONS",__doc);
      var _loc7_ = __doc.childNodes.length;
      var _loc3_ = 0;
      var _loc5_;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < _loc7_)
      {
         _loc5_ = __doc.childNodes[_loc3_].nodeName.toLowerCase();
         _loc2_ = __doc.childNodes[_loc3_].attributes.value;
         switch(_loc5_)
         {
            case "fullscreen":
               utils.storages.CStaticStorage.setData("OPTIONS_FULLSCREEN",parseInt(_loc2_));
               this.owner.Comm.sendFullScreen(parseInt(_loc2_));
               break;
            case "checkupdate":
               _loc4_ = parseInt(_loc2_);
               utils.storages.CStaticStorage.setData("OPTIONS_CHECKUPDATE",_loc4_);
               break;
            case "installationid":
               this.owner.setInstId(_loc2_);
               break;
            case "intro":
               utils.storages.CStaticStorage.setData("OPTIONS_INTRO",parseInt(_loc2_));
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function parseRegisterCrib(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "registercrib")
      {
         return undefined;
      }
      var _loc4_ = __doc.attributes.name;
      var _loc6_ = parseInt(__doc.attributes.result);
      var _loc7_ = __doc.attributes.reason;
      var _loc3_;
      var _loc2_;
      switch(_loc6_)
      {
         case 0:
            this.owner.User.saveCribStats(0,1,0);
            _loc3_ = this.owner.popupMng_mc.popup_array;
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_].saveCrib != null)
               {
                  _loc3_[_loc2_].saveCrib(_loc4_);
               }
               _loc2_ = _loc2_ + 1;
            }
            break;
         case 1:
            this.owner.popupMng_mc.openPopup("big","\n \n" + _loc7_,5);
         default:
            return;
      }
   }
   function parseSaveCrib(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "savecrib")
      {
         return undefined;
      }
      var _loc5_ = parseInt(__doc.attributes.result);
      var _loc7_ = __doc.attributes.reason;
      var _loc3_ = __doc.attributes.name;
      var _loc6_ = __doc.attributes.register;
      var _loc4_ = __doc.attributes.currCrib;
      switch(_loc5_)
      {
         case 0:
            if(_loc6_ == 0)
            {
               this.owner.User.saveCribStats(0,0,1);
               return undefined;
            }
            this.owner.User.saveCribStats(0,1,1);
            this.owner.User.setSaveCrib(_loc3_,_loc4_);
            break;
         case 1:
            this.owner.User.cleaSaveCrib(_loc3_);
            this.owner.popupMng_mc.openPopup("big","\n \n" + _loc7_,5);
            this.owner.Comm.saveData(this.owner.User.getName(),"profile",this.owner.User.getData());
         default:
            return;
      }
   }
   function parseLoadCrib(__doc)
   {
      if(__doc == undefined)
      {
         return undefined;
      }
      var _loc8_ = __doc.attributes.name;
      var _loc6_ = parseInt(__doc.attributes.result);
      var _loc7_ = __doc.attributes.reason;
      var _loc3_ = __doc.firstChild;
      var _loc5_ = this.owner.screenMng_mc.getScreenByName("station_mc");
      var _loc4_ = this.owner.screenMng_mc.getScreenByName("cribViewer_mc");
      switch(_loc6_)
      {
         case 0:
            if(_loc4_ != undefined)
            {
               utils.storages.CStaticStorage.setData("WIEWER_CRIB_XML",_loc3_);
               _loc4_.container.correctOpenCrib();
            }
            else if(_loc5_ != undefined)
            {
               utils.storages.CStaticStorage.setData("WIEWER_CRIB_XML",_loc3_);
               _loc5_.container.container.correctOpenCrib();
            }
            break;
         case 1:
            this.closeLoadWindow();
            this.owner.popupMng_mc.openPopup("small",_loc7_,5);
         default:
            return;
      }
   }
   function parseStatistics(__doc)
   {
      if(__doc == undefined)
      {
         return undefined;
      }
      var _loc1_ = parseInt(__doc.attributes.result);
      var _loc3_ = __doc.attributes.reason;
      if(_loc1_ != 0)
      {
      }
   }
   function parseError(__doc)
   {
      if(__doc == undefined)
      {
         return undefined;
      }
      this.closeLoadWindow();
      this.owner.popupMng_mc.openPopup("small","Galaxy:\nCommunication error",5);
   }
   function parsePing(__doc)
   {
      if(__doc == undefined)
      {
         return undefined;
      }
      var _loc3_ = parseInt(__doc.attributes.cribs);
      var _loc2_ = parseInt(__doc.attributes.result);
      var _loc4_ = __doc.attributes.reason;
   }
   function parseUsers(__doc)
   {
      if(__doc == undefined || __doc.nodeName.toLowerCase() != "users")
      {
         return undefined;
      }
      this.owner.users_array.removeAll();
      this.owner.users_array.addItem({label:"",data:{name:"",password:"",savepassword:0,hintQ:"",hintA:""}});
      var _loc11_ = __doc.childNodes.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc8_;
      var _loc5_;
      var _loc10_;
      var _loc9_;
      while(_loc2_ < _loc11_)
      {
         if(__doc.childNodes[_loc2_].nodeName == "user")
         {
            _loc4_ = __doc.childNodes[_loc2_].attributes.name;
            _loc8_ = __doc.childNodes[_loc2_].attributes.password;
            _loc5_ = parseInt(__doc.childNodes[_loc2_].attributes.savepassword);
            _loc10_ = __doc.childNodes[_loc2_].attributes.hintq;
            _loc9_ = __doc.childNodes[_loc2_].attributes.hinta;
            this.owner.users_array.addItem({label:_loc4_,data:{name:_loc4_,password:_loc8_,savepassword:_loc5_,hintQ:_loc10_,hintA:_loc9_}});
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function closeLoadWindow(Void)
   {
      var _loc3_ = this.owner.screenMng_mc.getScreenByName("station_mc");
      var _loc2_ = this.owner.screenMng_mc.getScreenByName("cribViewer_mc");
      if(_loc3_ != undefined)
      {
         _loc3_.container.container.errorOpenCrib();
      }
      if(_loc2_ != undefined)
      {
         _loc2_.container.errorOpenCrib();
      }
   }
}
