class CChatPluginMng
{
   var ChatPlugin;
   var aPlayers;
   var aScreens;
   var aTempPlayers;
   var chatTab;
   var failureTimeout;
   var isInited;
   var maxCribGuests;
   var owner_mc;
   var room_id;
   var room_type;
   var root_mc;
   var user_cls;
   function CChatPluginMng(__owner, __type, __id, __screens)
   {
      this.root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.owner_mc = __owner;
      this.room_type = __type;
      this.room_id = __id;
      this.aScreens = __screens;
      this.user_cls = this.root_mc.User;
      this.init();
   }
   function init(Void)
   {
      this.aTempPlayers = new Array();
      this.aPlayers = new Array();
      this.isInited = false;
      this.maxCribGuests = 5;
      this.ChatPlugin = new Arkone.Plugins.CChatPlugin(this.root_mc.ArkOne,"h",String(utils.storages.CStaticStorage.getData("ARKONE_CHATPLUGINID")),"0",true);
      this.root_mc.ArkOne.addPlugin(this.ChatPlugin);
      this.ChatPlugin.onConnectService = utils.delegate.DelegateX.create(this,this.onConnectChatPlugin);
      this.ChatPlugin.onLoggedIn = utils.delegate.DelegateX.create(this,this.onLoggedIn);
      this.ChatPlugin.onReceiveMsg = utils.delegate.DelegateX.create(this,this.onReceiveMsg);
      this.ChatPlugin.onJoin = utils.delegate.DelegateX.create(this,this.onJoin);
      this.ChatPlugin.onReceiveCreateRoom = utils.delegate.DelegateX.create(this,this.onReceiveCreateRoom);
      this.ChatPlugin.onReceivePlayerList = utils.delegate.DelegateX.create(this,this.onReceivePlayerJoin);
      this.ChatPlugin.onReceivePlayerRemove = utils.delegate.DelegateX.create(this,this.onReceivePlayerRemove);
      this.ChatPlugin.onReceiveSpecialEvent = utils.delegate.DelegateX.create(this,this.onReceiveSpecialEvent);
      this.ChatPlugin.onReceivePlayerProperties = utils.delegate.DelegateX.create(this,this.onReceivePlayerProperties);
      this.ChatPlugin.onReceivePlayerConnected = utils.delegate.DelegateX.create(this,this.onReceivePlayerConnected);
      this.ChatPlugin.onReceivePlayerDisconnected = utils.delegate.DelegateX.create(this,this.onReceivePlayerDisconnected);
      this.root_mc.toolBar_mc.chatMng_mc.chatBoard_mc.speakBtnClick = utils.delegate.DelegateX.create(this,this.sendChatMsg);
      this.root_mc.ArkOne.setUser({av:this.user_cls.getBittyByte().id,dl:this.getDL()});
      var _loc3_ = utils.storages.CStaticStorage.getData("JOINROOM_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("JOINROOM_TIMEOUT")) : 15;
      if(this.room_type == "0")
      {
         this.ChatPlugin.onReceiveKickOutPlayer = utils.delegate.DelegateX.create(this,this.onReceiveKickOutPlayer);
         this.ChatPlugin.onReceiveCreatorLeaveCrib = utils.delegate.DelegateX.create(this,this.onReceiveCreatorLeaveCrib);
         if(this.room_id == null)
         {
            this.ChatPlugin.sendCreateRoom(this.room_type);
         }
         else
         {
            this.ChatPlugin.sendJoinRoom(this.room_type,this.room_id);
            this.failureTimeout = _global.setTimeout(this,"onFailedInitialization",_loc3_ * 1000);
         }
      }
      else
      {
         this.ChatPlugin.sendJoinRoom(this.room_type);
         this.failureTimeout = _global.setTimeout(this,"onFailedInitialization",_loc3_ * 1000);
      }
   }
   function onFailedInitialization(Void)
   {
      if(this.isInited)
      {
         return undefined;
      }
      if(this.room_type == "0")
      {
         this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("crib_chat_failed"),10);
      }
      else
      {
         this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("chat_room_failed"),10);
      }
      this.root_mc.screenMng_mc.closeScreen(this.owner_mc.screen);
      this.root_mc.toolBar_mc.showBtomHUD();
   }
   function removePlugin(Void)
   {
      this.root_mc.ArkOne.removePlugin(this.ChatPlugin);
   }
   function onLoggedIn(Void)
   {
      this.ChatPlugin.sendJoinRoom(this.room_type,this.room_id);
   }
   function onConnectChatPlugin(connected)
   {
      var _loc2_;
      if(!connected)
      {
         _loc2_ = this.root_mc.popupMng_mc.getPopupByType("disconnect");
         if(_loc2_ == null)
         {
            this.root_mc.popupMng_mc.openDisconnectPopup(this.owner_mc);
         }
         this.root_mc.screenMng_mc.closeScreen(this.owner_mc.screen);
      }
   }
   function onReceivePlayerConnected(doc)
   {
      var _loc2_ = doc.attributes.id;
      this.setPlayerStatus(_loc2_,true);
   }
   function onReceivePlayerDisconnected(doc)
   {
      var _loc2_ = doc.attributes.id;
      this.setPlayerStatus(_loc2_,false);
   }
   function setPlayerStatus(__id, __status)
   {
      var _loc3_ = this.getPlayerById(__id);
      var _loc2_;
      if(_loc3_ != null)
      {
         for(var _loc5_ in this.aScreens)
         {
            _loc2_ = this.aScreens[_loc5_][_loc3_.avatar];
            if(_loc2_ != null)
            {
               _loc2_._alpha = !__status ? 50 : 100;
            }
         }
      }
   }
   function onReceiveMsg(doc)
   {
      var _loc7_ = doc.attributes.n;
      var _loc4_ = doc.attributes.m;
      this.root_mc.toolBar_mc.chatMng_mc.chatBoard_mc.addMsg("r",this.room_type,_loc7_,_loc4_);
      var _loc5_ = this.getPlayerByName(_loc7_);
      var _loc2_;
      var _loc3_;
      if(_loc5_ != null)
      {
         for(var _loc6_ in this.aScreens)
         {
            _loc2_ = this.aScreens[_loc6_][_loc5_.avatar];
            if(_loc2_ != null && _loc2_._visible)
            {
               _loc3_ = new CChatBubble(_loc4_,_loc2_);
            }
         }
      }
   }
   function onJoin(doc)
   {
      var _loc2_ = doc.attributes.r;
      var _loc4_;
      var _loc10_;
      var _loc3_;
      if(_loc2_ == "0")
      {
         this.isInited = true;
         if(this.room_id == null)
         {
            this.room_id = doc.attributes.id;
         }
         _loc4_ = this.user_cls.getBittyByte();
         _loc10_ = _loc4_.id;
         this.addPlayer({name:this.root_mc.ArkOne.getUser().login,id:this.root_mc.ArkOne.getUser().userId,funkeyid:_loc10_,dl:this.getDL(),av:"bitty_mc",pl:new Array()});
         _loc3_ = this.room_type != "0" ? "CHAT ROOM" : "CRIB CHAT";
         this.chatTab = this.root_mc.toolBar_mc.chatMng_mc.chatBoard_mc.addFirstTab("r",_loc3_,this.room_type);
         this.owner_mc.initialized();
      }
      else
      {
         this.onFailedInitialization();
      }
   }
   function onReceiveCreateRoom(doc)
   {
      this.isInited = true;
      utils.storages.CStaticStorage.setData("IS_CRIB_CHAT",true);
      var _loc3_ = this.room_type != "0" ? "CHAT ROOM" : "CRIB CHAT";
      this.chatTab = this.root_mc.toolBar_mc.chatMng_mc.chatBoard_mc.addFirstTab("r",_loc3_,this.room_type);
      if(this.room_type == "0" && doc.attributes.mx != null && doc.attributes.mx != "")
      {
         this.maxCribGuests = parseInt(doc.attributes.mx);
      }
      var _loc9_ = this.user_cls.getBittyByte().id;
      var _loc4_ = this.addPlayer({name:this.root_mc.ArkOne.getUser().login,id:this.root_mc.ArkOne.getUser().userId,funkeyid:_loc9_,dl:this.getDL(),av:"bitty_mc",pl:new Array()});
      _loc4_.isHost = true;
      this.root_mc.toolBar_mc.chatMng_mc.buddiesList_mc.onRegisterCribChat(this);
      this.owner_mc.initialized();
   }
   function onReceivePlayerJoin(doc)
   {
      var _loc10_ = doc.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc9_;
      var _loc7_;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < _loc10_)
      {
         _loc2_ = doc.childNodes[_loc3_];
         _loc9_ = _loc2_.attributes.f;
         _loc7_ = _loc2_.attributes.uid;
         _loc4_ = _loc2_.attributes.n;
         _loc5_ = _loc2_.attributes.dl;
         this.aTempPlayers.push({name:_loc4_,id:_loc7_,funkeyid:_loc9_,dl:_loc5_,isHost:false,pl:new Array()});
         _loc3_ = _loc3_ + 1;
      }
      if(this.owner_mc.ready4chat)
      {
         this.initPlayers();
         if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")) && this.owner_mc.sType == "crib")
         {
            this.sendCribChatLayout(this.user_cls.createGribXml());
         }
      }
   }
   function initPlayers(Void)
   {
      var _loc9_ = this.aTempPlayers.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc9_)
      {
         _loc3_ = this.addPlayer({name:this.aTempPlayers[_loc2_].name,id:this.aTempPlayers[_loc2_].id,funkeyid:this.aTempPlayers[_loc2_].funkeyid,dl:this.aTempPlayers[_loc2_].dl,pl:this.aTempPlayers[_loc2_].pl});
         _loc3_.isHost = this.aTempPlayers[_loc2_].isHost;
         _loc2_ = _loc2_ + 1;
      }
      if(this.room_type == "0" && this.owner_mc.sType == "crib" && _loc9_ > 0)
      {
         this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("accept_crib_invite",[this.aTempPlayers[_loc9_ - 1].name]),3);
      }
      if(_loc9_ > 0)
      {
         this.sendPlayerLocation();
      }
      this.aTempPlayers = new Array();
   }
   function onReceivePlayerRemove(doc)
   {
      var _loc2_ = doc.attributes.id;
      this.removePlayer(_loc2_);
   }
   function onReceiveSpecialEvent(doc)
   {
      var _loc25_ = doc.childNodes.length;
      var _loc7_ = 0;
      var _loc2_;
      var _loc19_;
      var _loc17_;
      var _loc8_;
      var _loc20_;
      var _loc13_;
      var _loc12_;
      var _loc9_;
      var _loc22_;
      var _loc11_;
      var _loc14_;
      var _loc3_;
      var _loc5_;
      var _loc10_;
      var _loc4_;
      var _loc23_;
      var _loc6_;
      var _loc24_;
      var _loc21_;
      var _loc18_;
      var _loc16_;
      while(_loc7_ < _loc25_)
      {
         _loc2_ = doc.childNodes[_loc7_];
         _loc19_ = _loc2_.nodeName.toLowerCase();
         switch(_loc19_)
         {
            case "pl":
               _loc17_ = _loc2_.attributes.id;
               _loc8_ = _loc2_.attributes.a;
               _loc20_ = _loc2_.attributes.n;
               _loc13_ = _loc2_.attributes.s;
               _loc12_ = _loc20_.split(":");
               _loc9_ = this.getPlayerById(_loc17_);
               if(_loc9_ != null)
               {
                  if(this.aScreens[_loc13_] != null && _loc9_.avatar != "bitty_mc")
                  {
                     _loc22_ = this.aScreens[_loc13_].grid_mc.getNodeAt({x:Number(_loc12_[0]),y:Number(_loc12_[1])});
                     if(this.aScreens[_loc13_][_loc9_.avatar] != null)
                     {
                        _loc11_ = this.aScreens[_loc13_].getInstanceAtDepth(this.aScreens[_loc13_].grid_mc.getDepthForNode(_loc22_));
                        if(_loc11_ != null && _loc11_ != this.aScreens[_loc13_][_loc9_.avatar])
                        {
                           _loc22_ = this.getFreeNodeNear(this.aScreens[_loc13_].grid_mc,_loc22_,0);
                        }
                        this.aScreens[_loc13_].grid_mc.moveToNode(this.aScreens[_loc13_][_loc9_.avatar],_loc22_);
                        if(_loc8_ == "1")
                        {
                           this.aScreens[_loc13_][_loc9_.avatar]._visible = true;
                           this.aScreens[_loc13_][_loc9_.avatar].setActive(true);
                        }
                        else
                        {
                           this.aScreens[_loc13_][_loc9_.avatar]._visible = false;
                           this.aScreens[_loc13_][_loc9_.avatar].setActive(false);
                           this.aScreens[_loc13_].grid_mc.setNodeFree(_loc22_);
                        }
                     }
                  }
               }
               else
               {
                  _loc14_ = this.aTempPlayers.length;
                  _loc3_ = 0;
                  while(_loc3_ < _loc14_)
                  {
                     if(this.aTempPlayers[_loc3_].id == _loc17_)
                     {
                        if(this.aTempPlayers[_loc3_].pl == null)
                        {
                           this.aTempPlayers[_loc3_].pl = new Array();
                        }
                        this.aTempPlayers[_loc3_].pl[_loc13_] = {x:Number(_loc12_[0]),y:Number(_loc12_[1]),act:_loc8_};
                        break;
                     }
                     _loc3_ = _loc3_ + 1;
                  }
               }
               break;
            case "cr":
               _loc17_ = _loc2_.attributes.id;
               _loc9_ = this.getPlayerById(_loc17_);
               if(_loc9_ != null)
               {
                  _loc9_.isHost = true;
               }
               else
               {
                  _loc14_ = this.aTempPlayers.length;
                  _loc3_ = 0;
                  while(_loc3_ < _loc14_)
                  {
                     if(this.aTempPlayers[_loc3_].id == _loc17_)
                     {
                        this.aTempPlayers[_loc3_].isHost = true;
                        break;
                     }
                     _loc3_ = _loc3_ + 1;
                  }
               }
               if(_loc2_.childNodes.length > 0 && _loc2_.firstChild.nodeName == "profile")
               {
                  utils.storages.CStaticStorage.setData("CHAT_CRIB_XML",_loc2_.firstChild);
               }
               break;
            case "mv":
               _loc17_ = _loc2_.attributes.id;
               _loc20_ = _loc2_.attributes.n;
               _loc13_ = _loc2_.attributes.s;
               _loc12_ = _loc20_.split(":");
               _loc9_ = this.getPlayerById(_loc17_);
               if(_loc9_ != null && this.aScreens[_loc13_] != null)
               {
                  _loc22_ = this.aScreens[_loc13_].grid_mc.getNodeAt({x:Number(_loc12_[0]),y:Number(_loc12_[1])});
                  this.aScreens[_loc13_][_loc9_.avatar].isRunner = true;
                  this.aScreens[_loc13_][_loc9_.avatar].walkToNode(_loc22_);
               }
               break;
            case "od":
               _loc17_ = _loc2_.attributes.id;
               _loc5_ = _loc2_.attributes.f;
               _loc10_ = _loc2_.attributes.t;
               _loc4_ = this.aScreens[_loc5_]["guest" + _loc17_ + "_mc"];
               if(_loc4_ != null && this.aScreens[_loc5_] != null)
               {
                  _loc4_._visible = false;
                  _loc4_.setActive(false);
                  this.aScreens[_loc5_].grid_mc.setNodeFree(_loc4_.node);
               }
               _loc4_ = this.aScreens[_loc10_]["guest" + _loc17_ + "_mc"];
               if(_loc4_ != null && this.aScreens[_loc10_] != null)
               {
                  _loc4_._visible = true;
                  _loc4_.setActive(true);
                  this.aScreens[_loc10_].grid_mc.setNodeBusy(_loc4_.node);
               }
               break;
            case "ia":
               _loc17_ = _loc2_.attributes.id;
               _loc23_ = _loc2_.attributes.o;
               _loc13_ = _loc2_.attributes.s;
               _loc6_ = _loc2_.attributes.a;
               if(this.aScreens[_loc13_] != null)
               {
                  if(_loc6_ == "" || _loc6_ == null)
                  {
                     this.aScreens[_loc13_]["item_" + _loc23_].container_mc._mc.play();
                  }
                  else
                  {
                     this.aScreens[_loc13_]["item_" + _loc23_].container_mc[_loc6_](_loc2_);
                  }
               }
               break;
            case "pi":
               _loc17_ = _loc2_.attributes.id;
               _loc24_ = Number(_loc2_.attributes.x);
               _loc21_ = Number(_loc2_.attributes.y);
               _loc18_ = _loc2_.attributes.o;
               _loc16_ = _loc2_.attributes.s;
               _loc13_ = _loc2_.attributes.sid;
               if(this.aScreens[_loc13_] != null)
               {
                  this.aScreens[_loc13_].putItemForChat(_loc17_,_loc24_,_loc21_,_loc18_,_loc16_);
               }
               break;
            case "ri":
               _loc23_ = _loc2_.attributes.o;
               _loc13_ = _loc2_.attributes.s;
               if(this.aScreens[_loc13_] != null)
               {
                  this.aScreens[_loc13_].removeItemForChat(_loc23_);
               }
         }
         _loc7_ = _loc7_ + 1;
      }
   }
   function onReceivePlayerProperties(doc)
   {
      var _loc10_ = doc.childNodes.length;
      var _loc7_ = 0;
      var _loc4_;
      var _loc8_;
      var _loc6_;
      var _loc3_;
      var _loc2_;
      var _loc5_;
      while(_loc7_ < _loc10_)
      {
         _loc4_ = doc.childNodes[_loc7_];
         _loc8_ = _loc4_.attributes.uid;
         _loc6_ = _loc4_.attributes.f;
         _loc3_ = _loc4_.attributes.dl;
         _loc2_ = this.getPlayerById(_loc8_);
         if(_loc2_ != null && _loc2_.funkeyid != _loc6_)
         {
            _loc5_ = this.root_mc.DataMng.getFunkeyData(_loc6_);
            if(_loc5_ != null)
            {
               _loc2_.funkeyid = _loc6_;
               for(var _loc9_ in this.aScreens)
               {
                  this.aScreens[_loc9_][_loc2_.avatar].setData(_loc5_);
               }
            }
         }
         if(_loc2_ != null && _loc2_.dl != _loc3_)
         {
            _loc2_.dl = _loc3_;
            for(_loc9_ in this.aScreens)
            {
               this.setDirtFamMood(this.aScreens[_loc9_][_loc2_.avatar],_loc3_);
            }
         }
         _loc7_ = _loc7_ + 1;
      }
   }
   function onReceiveKickOutPlayer(doc)
   {
      var _loc2_ = doc.attributes.id;
      if(_loc2_ == this.root_mc.ArkOne.getUser().userId)
      {
         this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("buddy_kickout",[this.getHost().name]),5);
         this.root_mc.screenMng_mc.closeScreen(this.owner_mc.screen);
      }
      else
      {
         this.removePlayer(_loc2_);
      }
   }
   function onReceiveCreatorLeaveCrib(doc)
   {
      var _loc2_ = doc.attributes.id;
      this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("host_leave_crib",[this.getPlayerById(_loc2_).name]),5);
      this.root_mc.screenMng_mc.closeScreen(this.owner_mc.screen);
   }
   function onLeaveRoom(Void)
   {
      _global.clearTimeout(this.failureTimeout);
      this.ChatPlugin.sendLeaveRoom(this.room_type);
      this.root_mc.toolBar_mc.chatMng_mc.chatBoard_mc.removeTab(this.chatTab.id);
      var _loc4_ = this.aPlayers.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         if(!(this.room_type == "0" && this.owner_mc.sType == "crib" && this.aPlayers[_loc3_].avatar == "bitty_mc"))
         {
            this.removePlayer(this.aPlayers[_loc3_].id);
         }
         _loc3_ = _loc3_ + 1;
      }
      this.aPlayers = new Array();
      this.aTempPlayers = new Array();
      if(this.room_type == "0" && this.owner_mc.sType == "crib")
      {
         this.root_mc.updateAllBuddies({inCrib:0});
         this.root_mc.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
      }
   }
   function sendKickOutFromCrib(uid)
   {
      this.ChatPlugin.sendKickOutFromCrib(this.room_type,uid);
   }
   function sendChatMsg(msg)
   {
      this.ChatPlugin.sendChatMsg(msg,this.room_type);
   }
   function onUpdateAvatar(Void)
   {
      this.root_mc.ArkOne.setUser({av:this.user_cls.getBittyByte().id,dl:this.getDL()});
      this.ChatPlugin.sendChangeProperties(this.room_type);
   }
   function sendPlayerLocation(Void)
   {
      var _loc4_ = new Array();
      var _loc3_ = new XML();
      var _loc2_;
      for(var _loc5_ in this.aScreens)
      {
         if(this.aScreens[_loc5_].bitty_mc.node != null)
         {
            _loc2_ = _loc3_.createElement("pl");
            _loc2_.attributes.n = this.aScreens[_loc5_].bitty_mc.node.x + ":" + this.aScreens[_loc5_].bitty_mc.node.y;
            _loc2_.attributes.s = _loc5_;
            _loc2_.attributes.id = this.root_mc.ArkOne.getUser().userId;
            _loc2_.attributes.a = Number(this.aScreens[_loc5_]._visible);
            _loc3_.appendChild(_loc2_);
            CLogger.trace("CChatPluginMng::sendPlayerLocation: " + _loc2_);
            _loc4_.push(_loc2_);
         }
      }
      this.ChatPlugin.sendEvent(_loc4_,this.room_type);
   }
   function sendCribChatLayout(crib_xml)
   {
      CLogger.trace("CChatPluginMng::sendCribChatLayout: " + crib_xml);
      if(crib_xml == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("cr");
      _loc2_.attributes.id = this.root_mc.ArkOne.getUser().userId;
      _loc2_.appendChild(crib_xml);
      _loc3_.appendChild(_loc2_);
      this.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.room_type);
   }
   function onPlayerMove(__n, __sid)
   {
      if(__n == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("mv");
      _loc2_.attributes.n = __n.x + ":" + __n.y;
      _loc2_.attributes.s = __sid;
      _loc2_.attributes.id = this.root_mc.ArkOne.getUser().userId;
      _loc3_.appendChild(_loc2_);
      this.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.room_type);
   }
   function onOpenDoor(__from, __to)
   {
      if(__from == null || __to == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("od");
      _loc2_.attributes.f = __from;
      _loc2_.attributes.t = __to;
      _loc2_.attributes.id = this.root_mc.ArkOne.getUser().userId;
      _loc3_.appendChild(_loc2_);
      this.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.room_type);
   }
   function onItemActivate(__ord, __sid)
   {
      if(__ord == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("ia");
      _loc2_.attributes.o = __ord;
      _loc2_.attributes.s = __sid;
      _loc2_.attributes.id = this.root_mc.ArkOne.getUser().userId;
      _loc3_.appendChild(_loc2_);
      this.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.room_type);
   }
   function onPutItem(__id, __x, __y, __ord, __scale, __sid)
   {
      if(__id == null || __sid == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("pi");
      _loc2_.attributes.id = __id;
      _loc2_.attributes.x = __x;
      _loc2_.attributes.y = __y;
      _loc2_.attributes.o = __ord;
      _loc2_.attributes.s = __scale;
      _loc2_.attributes.sid = __sid;
      _loc3_.appendChild(_loc2_);
      this.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.room_type);
   }
   function onRemoveItem(__ord, __sid)
   {
      if(__ord == null || __sid == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("ri");
      _loc2_.attributes.s = __sid;
      _loc2_.attributes.o = __ord;
      _loc3_.appendChild(_loc2_);
      this.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.room_type);
   }
   function addPlayer(__player)
   {
      if(__player.av == null || __player.av == "")
      {
         __player.av = "guest" + __player.id + "_mc";
      }
      var _loc7_ = this.root_mc.DataMng.getFunkeyData(__player.funkeyid);
      var _loc12_ = this.owner_mc.getActiveRoom().room_screen_id;
      var _loc19_;
      var _loc5_;
      var _loc4_;
      var _loc6_;
      for(var _loc13_ in this.aScreens)
      {
         if(this.aScreens[_loc13_].grid_mc != null)
         {
            _loc19_ = this.aScreens[_loc13_][__player.av];
            if(_loc19_ == null)
            {
               if(__player.av == "bitty_mc")
               {
                  this.aScreens[_loc13_].loadBittyByte(_loc7_);
                  this.aScreens[_loc13_][__player.av].setActive(true);
               }
               else
               {
                  _loc5_ = this.getNextFreeDepth(this.aScreens[_loc13_],this.aScreens[_loc13_].BITTY_DEPTH + 1);
                  if(_loc5_ != null)
                  {
                     _loc19_ = this.aScreens[_loc13_].attachMovie("bot_mc",__player.av,_loc5_,{data:_loc7_});
                     _loc19_.isWalker = false;
                     _global.setTimeout(_loc19_,"initGuest",200,__player.name);
                     _global.setTimeout(this,"setDirtFamMood",250,_loc19_,__player.dl);
                  }
               }
            }
            else if(__player.pl[_loc13_] == null && (this.owner_mc.sType == "crib" || this.owner_mc.sType == "crib_chat"))
            {
               __player.pl[_loc13_] = {x:_loc19_.node.x,y:_loc19_.node.y,act:(_loc12_ != _loc13_ ? "0" : "1")};
            }
            if(__player.pl[_loc13_] != null)
            {
               _loc4_ = this.aScreens[_loc13_].grid_mc.getNodeAt(__player.pl[_loc13_]);
               _loc6_ = this.aScreens[_loc13_].getInstanceAtDepth(this.aScreens[_loc13_].grid_mc.getDepthForNode(_loc4_));
               if(_loc6_ != null && _loc6_ != _loc19_)
               {
                  _loc4_ = this.getFreeNodeNear(this.aScreens[_loc13_].grid_mc,_loc4_,0);
               }
            }
            if(_loc4_ == null)
            {
               _loc4_ = this.getFreeNodeNear(this.aScreens[_loc13_].grid_mc,this.aScreens[_loc13_].bittyStartNode,2);
               __player.pl[_loc13_] = {x:_loc4_.x,y:_loc4_.y,act:"0"};
            }
            this.aScreens[_loc13_].grid_mc.moveToNode(this.aScreens[_loc13_][__player.av],_loc4_);
            if(_loc19_ != null)
            {
               if((__player.pl[_loc13_].act == null || __player.pl[_loc13_].act == "0") && __player.av != "bitty_mc")
               {
                  this.aScreens[_loc13_].grid_mc.setNodeFree(_loc4_);
                  _loc19_.setActive(false);
                  _loc19_._visible = false;
               }
               else
               {
                  this.aScreens[_loc13_].grid_mc.setNodeBusy(_loc4_);
                  _loc19_.setActive(true);
                  _loc19_._visible = true;
               }
            }
         }
      }
      if(this.room_type == "0" && this.owner_mc.sType == "crib")
      {
         this.root_mc.updateBuddy({id:__player.id,inCrib:1});
         this.root_mc.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
      }
      var _loc14_ = this.getPlayerById(__player.id);
      if(_loc14_ == null)
      {
         _loc14_ = new Object({name:__player.name,id:__player.id,funkeyid:__player.funkeyid,avatar:__player.av,dl:__player.dl,isHost:this.room_type == "0" && this.owner_mc.sType == "crib"});
         this.aPlayers.push(_loc14_);
      }
      return _loc14_;
   }
   function getNextFreeDepth(mcScreen, nStartDepth)
   {
      if(mcScreen == null || nStartDepth == null)
      {
         return undefined;
      }
      var _loc1_ = 0;
      while(true)
      {
         if(mcScreen.getInstanceAtDepth(nStartDepth + _loc1_) == null)
         {
            return nStartDepth + _loc1_;
         }
         _loc1_ = _loc1_ + 1;
         if(_loc1_ > 100)
         {
            return null;
         }
      }
   }
   function removePlayer(id)
   {
      var _loc7_ = this.aPlayers.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc7_)
      {
         if(this.aPlayers[_loc3_].id == id)
         {
            if(this.room_type == "0" && this.owner_mc.sType == "crib")
            {
               this.root_mc.updateBuddy({id:id,inCrib:0});
               this.root_mc.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
            }
            for(var _loc6_ in this.aScreens)
            {
               _loc2_ = this.aScreens[_loc6_][this.aPlayers[_loc3_].avatar];
               this.aScreens[_loc6_].grid_mc.setNodeFree(_loc2_.node);
               _loc2_.removeMovieClip();
            }
            this.aPlayers.splice(_loc3_,1);
            break;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function getPlayerByName(name)
   {
      var _loc3_ = this.aPlayers.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.aPlayers[_loc2_].name == name)
         {
            return this.aPlayers[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getPlayerById(id)
   {
      var _loc3_ = this.aPlayers.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.aPlayers[_loc2_].id == id)
         {
            return this.aPlayers[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getHost(Void)
   {
      var _loc3_ = this.aPlayers.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.aPlayers[_loc2_].isHost)
         {
            return this.aPlayers[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getFreeRandomNode(__grid)
   {
      var _loc6_ = {x:__grid._x + 25,y:__grid._y};
      var _loc7_ = {x:__grid._x + __grid.width - 25,y:__grid._y + __grid.height - 25};
      var _loc5_ = 0;
      var _loc2_;
      var _loc4_;
      while(true)
      {
         _loc2_ = __grid.getRandomNode(_loc6_,_loc7_);
         if(!(_loc2_ == null || this.owner_mc.bittyStartNode.x == _loc2_.x && this.owner_mc.bittyStartNode.y == _loc2_.y))
         {
            _loc4_ = __grid.pathFinder.getPath(_loc2_,this.owner_mc.bittyStartNode);
            if(_loc4_.length > 0)
            {
               return _loc2_;
            }
            _loc5_ = _loc5_ + 1;
            if(_loc5_ > 30)
            {
               break;
            }
         }
      }
   }
   function getFreeNodeNear(__grid, __start, __dist)
   {
      if(__grid == null || __start == null)
      {
         return undefined;
      }
      var _loc6_ = new Array();
      _loc6_[__start.x + ":" + __start.y] = __start;
      var _loc7_ = new Array();
      _loc7_.push(__start);
      var _loc9_;
      var _loc1_;
      var _loc4_;
      var _loc2_;
      var _loc3_;
      while(_loc7_.length > 0)
      {
         _loc9_ = _loc7_.shift();
         _loc1_ = __grid.getNeighbors(_loc9_);
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = Math.floor(Math.random() * _loc1_.length);
            _loc3_ = _loc1_[_loc2_].x + ":" + _loc1_[_loc2_].y;
            if(_loc6_[_loc3_] == null)
            {
               if(_loc1_[_loc2_].path && !_loc1_[_loc2_].busy && Math.abs(_loc1_[_loc2_].x - __start.x) > __dist && Math.abs(_loc1_[_loc2_].y - __start.y) > __dist)
               {
                  return _loc1_[_loc2_];
               }
               _loc7_.push(_loc1_[_loc2_]);
               _loc6_[_loc3_] = 1;
            }
            _loc1_.splice(_loc2_,1);
            _loc4_ = _loc4_ + 1;
         }
      }
   }
   function checkPlayersCnt(Void)
   {
      if(this.aPlayers.length > 1)
      {
         utils.storages.CStaticStorage.setData("IS_CRIB_CHAT",true);
      }
      else
      {
         utils.storages.CStaticStorage.setData("IS_CRIB_CHAT",false);
      }
   }
   function inviteAllowed(Void)
   {
      return this.getNumberOfPlayers() < this.maxCribGuests;
   }
   function getNumberOfPlayers(Void)
   {
      return this.aTempPlayers.length + this.aPlayers.length;
   }
   function getDL(Void)
   {
      var _loc2_ = String(this.user_cls.getDirtLevel()) + "|";
      _loc2_ += this.user_cls._Trunk._oFamiliar == null ? " |" : this.user_cls._Trunk._oFamiliar.id + "|";
      _loc2_ += this.user_cls._Trunk._oMood == null ? " " : this.user_cls._Trunk._oMood.id;
      return _loc2_;
   }
   function setDirtFamMood(_mc, dl)
   {
      var _loc2_ = dl.split("|");
      var _loc4_ = parseInt(_loc2_[0]);
      if(_mc.nDirtLevel == null || _mc.nDirtLevel != _loc4_)
      {
         _mc.updateDirtLevel(_loc4_);
      }
      var _loc5_ = _loc2_[1] != " " ? _loc2_[1] : null;
      _mc.setFamiliar(this.root_mc.DataMng.getFamiliarData(_loc5_));
      var _loc6_ = _loc2_[2] != " " ? _loc2_[2] : null;
      _mc.setMood(this.root_mc.DataMng.getMoodData(_loc6_));
   }
}
