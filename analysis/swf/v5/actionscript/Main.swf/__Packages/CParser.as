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
      var _loc9_ = __doc.childNodes.length;
      var _loc4_ = 0;
      var _loc2_;
      var _loc6_;
      var _loc8_;
      var _loc5_;
      var _loc7_;
      var _loc3_;
      while(_loc4_ < _loc9_)
      {
         _loc2_ = __doc.childNodes[_loc4_];
         _loc6_ = _loc2_.nodeName.toLowerCase();
         _loc8_ = _loc2_.nodeName.toLowerCase();
         switch(_loc6_)
         {
            case "commands":
               this.preParser(_loc2_);
               break;
            case "netcommands":
               _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"installationid","");
               _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"userid","");
               if(_loc5_ != "")
               {
                  this.owner.setInstId(_loc5_);
               }
               if(_loc7_ != "")
               {
                  this.owner.User.setUserId(_loc7_);
               }
               this.preParser(_loc2_);
               break;
            case "load":
               this.parseLoad(_loc2_);
               break;
            case "save":
               this.parseSave(_loc2_);
               break;
            case "createuser":
               this.parseCreateUser(_loc2_);
               break;
            case "opendialog":
               this.parseOpenDialog(_loc2_);
               break;
            case "radicaclose":
               this.owner.openCloseWindow();
               break;
            case "closedurl":
               this.parseClosedURL(_loc2_);
               break;
            case "bitybyte":
               this.parseBittyByte(_loc2_);
               break;
            case "rightclick":
               this.parseRightClick(_loc2_);
               break;
            case "checkupdate":
               this.parseCheckUpdate(_loc2_);
               break;
            case "loadupdate":
               this.parseLoadUpdate(_loc2_);
               break;
            case "progress":
               this.parseProgress(_loc2_);
               break;
            case "checktrunkupdate":
               this.parseCheckTrunkUpdate(_loc2_);
               break;
            case "loadtrunkupdate":
               this.parseLoadTrunkUpdate(_loc2_);
               break;
            case "trunkprogress":
               this.parseTrunkProgress(_loc2_);
               break;
            case "registercrib":
               this.parseRegisterCrib(_loc2_);
               break;
            case "savecrib":
               this.parseSaveCrib(_loc2_);
               break;
            case "loadcrib":
               this.parseLoadCrib(_loc2_);
               break;
            case "statistics":
               this.parseStatistics(_loc2_);
               break;
            case "error":
               this.parseError(_loc2_);
               break;
            case "ping":
               this.parsePing(_loc2_);
               break;
            case "version":
               this.parseVersion(_loc2_);
               break;
            case "postcard":
               this.parsePostCards(_loc2_);
               break;
            default:
               _loc3_ = utils.storages.CStaticStorage.getData(_loc6_);
               if(_loc3_ == null)
               {
                  this.parseAS3(_loc2_);
               }
               else
               {
                  _loc3_.fun.apply(_loc3_.owner,[_loc2_,_loc3_.event_obj]);
               }
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function parseLoad(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "load")
      {
         return undefined;
      }
      var _loc4_ = __doc.attributes.name;
      var _loc5_ = __doc.attributes.section;
      var _loc10_ = parseInt(__doc.attributes.result);
      var _loc11_ = __doc.attributes.reason;
      var _loc9_;
      if(_loc10_ != 0)
      {
         if(_loc5_ != "trunk" && _loc5_ != "ss_rooms")
         {
            if(this.owner.popupMng_mc.getPopupByType("ug_game") != null && _loc5_ == "uglevels")
            {
               _loc9_ = this.owner.popupMng_mc.getPopupByType("ug_game").oParams.room.name;
               if(_loc9_ != "" || _loc9_ != null)
               {
                  this.owner.Comm.saveData(this.owner.User.sName,"uglevels",this.getDefUGGameXML(),_loc9_);
                  this.owner.Comm.loadData(this.owner.User.sName,"uglevels",_loc9_);
               }
            }
            else
            {
               this.owner.popupMng_mc.openPopup("small",String("File is broken or missed - " + _loc5_ + ".rdf").toUpperCase());
            }
         }
         return undefined;
      }
      if(_loc5_ == "uglevels")
      {
         this.owner.popupMng_mc.getPopupByType("ug_game").content_mc.code_mc.setData(__doc.childNodes[0]);
         return undefined;
      }
      var _loc8_ = __doc.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc6_;
      var _loc0_;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = __doc.childNodes[_loc3_];
         _loc6_ = _loc2_.nodeName.toLowerCase();
         if((_loc0_ = _loc6_) !== "profile")
         {
            this.owner.DataMng.onLoadData(_loc2_,_loc4_,_loc5_);
         }
         else if(_loc4_ == "system")
         {
            this.owner.DataMng.onLoadData(_loc2_,_loc4_,_loc5_);
         }
         else
         {
            this.parseLoadUserProfile(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function parseSave(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "save")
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
   function parseCreateUser(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "createuser")
      {
         return undefined;
      }
      var _loc2_ = __doc.attributes.result;
      var _loc3_ = __doc.attributes.reason;
      if(_loc2_ != 0)
      {
      }
   }
   function parseLoadUserProfile(node_xml)
   {
      CLogger.trace("Parser::parseLoadUserProfile:: " + node_xml);
      var _loc5_ = unescape(node_xml.attributes.name);
      var _loc6_ = unescape(node_xml.attributes.password);
      var _loc3_ = unescape(utils.xml.CXMLUtils.getAttributeAsString(node_xml,"gname",""));
      var _loc4_ = this.owner.MsgMng.getMsgById("broken_profile");
      if(_loc5_.toLowerCase() != this.owner.User.oPlayerData.name.toLowerCase())
      {
         this.owner.popupMng_mc.getPopupByType("login").content_mc.code_mc.reLogin();
         this.owner.popupMng_mc.openPopup("small",_loc4_,5);
         return undefined;
      }
      if(_loc3_ != "" && _loc3_.toLowerCase() != this.owner.User.oPlayerData.gname.toLowerCase())
      {
         this.owner.popupMng_mc.getPopupByType("login").content_mc.code_mc.reLogin();
         this.owner.popupMng_mc.openPopup("small",_loc4_,5);
         return undefined;
      }
      this.owner.popupMng_mc.closePopup(this.owner.popupMng_mc.getPopupByType("login"));
      this.owner.User.checkProfileUser(node_xml);
   }
   function parseOpenDialog(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "opendialog")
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
      if(__doc == null || __doc.nodeName.toLowerCase() != "bitybyte")
      {
         return undefined;
      }
      var _loc4_ = __doc.attributes.id;
      var _loc2_ = _loc4_.substr(0,8);
      var _loc3_ = _loc4_.substr(8,8);
      utils.storages.CStaticStorage.setData("current_bitty",{mCode:_loc2_,bCode:_loc3_});
      utils.storages.CStaticStorage.setData("bitty_code",{mCode:_loc2_,bCode:_loc3_});
      this.owner.Hardware.checkConnectedFunkey(_loc2_,_loc3_);
   }
   function parseRightClick(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "rightclick")
      {
         return undefined;
      }
      var _loc4_ = parseInt(__doc.attributes.x);
      var _loc3_ = parseInt(__doc.attributes.y);
      this.owner.screenMng_mc.dispatchRightClick({x:_loc4_,y:_loc3_});
   }
   function parseCheckUpdate(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "checkupdate")
      {
         return undefined;
      }
      this.owner.update_mc.updateLoader("100","");
      var _loc3_ = parseInt(__doc.attributes.result);
      var _loc5_ = parseInt(__doc.attributes.size);
      var _loc4_ = __doc.attributes.extname;
      var _loc7_ = __doc.attributes.extversion;
      var _loc6_ = __doc.attributes.curversion;
      switch(_loc3_)
      {
         case 0:
            this.owner.endGameUpdate("empty");
            this.owner.setUpdateDate();
            break;
         case 1:
            this.owner.gCloseUpdate(__doc.attributes.reason,"s");
            break;
         case 2:
            this.owner.update_mc.setData(_loc6_,_loc7_,_loc4_,_loc5_);
            break;
         case 3:
            this.owner.gCloseUpdate(__doc.attributes.reason,"e");
         default:
            return;
      }
   }
   function parseProgress(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "progress")
      {
         return undefined;
      }
      var _loc3_ = __doc.attributes.percent;
      var _loc4_ = __doc.attributes.name;
      if(this.owner.update_mc != null)
      {
         this.owner.update_mc.updateLoader(_loc3_,_loc4_);
      }
   }
   function parseLoadUpdate(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "loadupdate")
      {
         return undefined;
      }
      var _loc3_ = parseInt(__doc.attributes.result);
      switch(_loc3_)
      {
         case 0:
            this.owner.update_mc.complitDownload();
            break;
         case 1:
            this.owner.gCloseUpdate(__doc.attributes.reason,"s");
         default:
            return;
      }
   }
   function parseCheckTrunkUpdate(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "checktrunkupdate")
      {
         return undefined;
      }
      var _loc3_ = parseInt(__doc.attributes.result);
      var _loc5_ = parseInt(__doc.attributes.size);
      var _loc4_ = __doc.attributes.extname;
      var _loc7_ = __doc.attributes.extversion;
      var _loc6_ = __doc.attributes.curversion;
      utils.storages.CStaticStorage.setData("CHECK_TRUNK_UPDATE",false);
      switch(_loc3_)
      {
         case 0:
            this.owner.setTrunkUpdate();
            this.owner.Comm.loadData("system","trunk");
            this.owner.Comm.loadData("system","ss_rooms");
            break;
         case 1:
         case 2:
         case 3:
         default:
            return;
      }
   }
   function parseTrunkProgress(__doc)
   {
   }
   function parseLoadTrunkUpdate(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "loadtrunkupdate")
      {
         return undefined;
      }
      var _loc1_ = parseInt(__doc.attributes.result);
      switch(_loc1_)
      {
         case 0:
         case 1:
         default:
            return;
      }
   }
   function parseRegisterCrib(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "registercrib")
      {
         return undefined;
      }
      var _loc4_ = unescape(__doc.attributes.name);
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
            this.owner.popupMng_mc.openPopup("big","\n \n" + _loc7_.toUpperCase(),5);
         default:
            return;
      }
   }
   function parseSaveCrib(__doc)
   {
      if(__doc == null || __doc.nodeName.toLowerCase() != "savecrib")
      {
         return undefined;
      }
      var _loc5_ = parseInt(__doc.attributes.result);
      var _loc7_ = __doc.attributes.reason;
      var _loc3_ = unescape(__doc.attributes.name);
      var _loc6_ = parseInt(__doc.attributes.register);
      var _loc4_ = __doc.attributes.currCrib;
      switch(_loc5_)
      {
         case 0:
            if(_loc6_ == 0)
            {
               this.owner.User.saveCribStats(0,0,1);
               this.owner.User.setCribName(_loc3_);
               return undefined;
            }
            this.owner.User.saveCribStats(0,1,1);
            this.owner.User.setSaveCrib(_loc3_,_loc4_);
            break;
         case 1:
            this.owner.User.cleaSaveCrib(_loc3_);
            this.owner.popupMng_mc.openPopup("big","\n \n" + _loc7_.toUpperCase(),5);
            this.owner.Comm.saveData(this.owner.User.sName,"profile",this.owner.User.getData());
         default:
            return;
      }
   }
   function parseLoadCrib(__doc)
   {
      if(__doc == null)
      {
         return undefined;
      }
      var _loc6_ = unescape(__doc.attributes.name);
      var _loc4_ = parseInt(__doc.attributes.result);
      var _loc7_ = __doc.attributes.reason;
      var _loc3_ = __doc.firstChild;
      var _loc5_ = this.owner.screenMng_mc.getTop();
      switch(_loc4_)
      {
         case 0:
            utils.storages.CStaticStorage.setData("WIEWER_CRIB_XML",_loc3_);
            _loc5_.container.container.correctOpenCrib(_loc3_,_loc6_);
            break;
         case 1:
            this.closeLoadWindow();
            this.owner.popupMng_mc.openPopup("small",_loc7_.toUpperCase(),5);
         default:
            return;
      }
   }
   function parseStatistics(__doc)
   {
      if(__doc == null)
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
      if(__doc == null)
      {
         return undefined;
      }
      this.closeLoadWindow();
      var _loc7_ = parseInt(__doc.attributes.result);
      var _loc6_ = __doc.firstChild;
      var _loc5_ = _loc6_.nodeName.toLowerCase();
      var _loc2_;
      var _loc3_;
      if(_loc5_ == "postcard")
      {
         _loc2_ = Number(_loc6_.attributes.cost);
         if(isNaN(_loc2_) || _loc2_ == null || _loc2_ == "")
         {
            _loc2_ = 0;
         }
         this.owner.User.changeBalance(_loc2_);
         if(_loc7_ == 1)
         {
            _loc3_ = this.owner.MsgMng.getMsgById("inet_con_error");
            this.owner.popupMng_mc.openPopup("small",_loc3_.toUpperCase(),10);
            return undefined;
         }
      }
      _loc3_ = this.owner.MsgMng.getMsgById("galaxy_error");
      if(_loc3_ == null || _loc3_ == "")
      {
         _loc3_ = "GALAXY:\nCOMMUNICATION ERROR";
      }
      this.owner.popupMng_mc.closeLoadScreen();
      var _loc4_ = utils.storages.CStaticStorage.getData(_loc5_).event_obj;
      _loc4_.funE.apply(_loc4_.owner,_loc4_.arg);
      this.owner.popupMng_mc.openPopup("small",_loc3_.toUpperCase(),10);
   }
   function parsePing(__doc)
   {
      if(__doc == null)
      {
         return undefined;
      }
      var _loc3_ = parseInt(__doc.attributes.cribs);
      var _loc2_ = parseInt(__doc.attributes.result);
      var _loc4_ = __doc.attributes.reason;
   }
   function parseVersion(__doc)
   {
      CLogger.trace("Parser::parseVersion: " + __doc);
      if(__doc == null)
      {
         return undefined;
      }
      var _loc2_ = __doc.attributes.id;
      utils.storages.CStaticStorage.setData("VERSION_EXE",__doc.attributes.exebuild);
      utils.storages.CStaticStorage.setData("VERSION_BUILD",__doc.attributes.filesbuild);
   }
   function parsePostCards(__doc)
   {
      if(__doc == null)
      {
         return undefined;
      }
      var _loc4_ = parseInt(__doc.attributes.result);
      var _loc5_ = __doc.attributes.reason;
      var _loc2_ = Number(__doc.attributes.cost);
      switch(_loc4_)
      {
         case 0:
         case 1:
            if(isNaN(_loc2_) || _loc2_ == "" || _loc2_ == null)
            {
               _loc2_ = 0;
            }
            this.owner.User.changeBalance(_loc2_);
            this.owner.popupMng_mc.openPopup("small",_loc5_.toUpperCase(),10);
         default:
            return;
      }
   }
   function parseClosedURL(__doc)
   {
      if(__doc == null)
      {
         return undefined;
      }
      var _loc4_ = __doc.attributes.id;
      var _loc2_ = this.owner.popupMng_mc.getPopupByType("trunk");
      if(_loc2_ != null)
      {
         _loc2_.content_mc.code_mc.sendLootBalanceRequest();
         _loc2_.content_mc.code_mc.sendTransactionsRequest();
      }
   }
   function closeLoadWindow(Void)
   {
      var _loc2_ = this.owner.screenMng_mc.getTop();
      _loc2_.container.container.errorOpenCrib();
   }
   function parseAS3(__doc)
   {
      if(__doc == null)
      {
         return undefined;
      }
      var _loc2_ = this.owner.screenMng_mc.getScreenByName("game_mc").container;
      _loc2_.parseAS3(__doc);
   }
   function getDefUGGameXML(Void)
   {
      var _loc1_ = new XML();
      var _loc2_ = _loc1_.createElement("game");
      _loc2_.appendChild(new XML("<level n=\"\"><level_data /></level>").firstChild);
      _loc1_.appendChild(_loc2_);
      return _loc1_;
   }
}
