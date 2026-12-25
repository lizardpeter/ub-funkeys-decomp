class controls.popup.trunk.CTrunkData extends CSmartPopup
{
   var PATH_TRUNK;
   var _DataMng;
   var _MsgMng;
   var _TrunkPlugin;
   var _User;
   var _aCategories;
   var _dpCleanings;
   var _dpFamiliars;
   var _dpItems;
   var _dpJammers;
   var _dpMoods;
   var _dpRooms;
   var _dpSplash;
   var _dpTransactions;
   var _mcCurrPage;
   var _mcPopup;
   var _mcRoot;
   var _nLootBalance;
   var _nTransCount;
   var _nTransPerPage;
   var _sfxClick;
   var attachMovie;
   var getNextHighestDepth;
   var success_sfx;
   function CTrunkData()
   {
      super();
      this.PATH_TRUNK = String(utils.storages.CStaticStorage.getData("PATH_TRUNK"));
   }
   function init(Void)
   {
      super.init();
      this._dpItems = new Array();
      this._dpCleanings = new Array();
      this._dpRooms = new Array();
      this._dpFamiliars = new Array();
      this._dpMoods = new Array();
      this._dpJammers = new Array();
      this._dpSplash = new Array();
      this._dpTransactions = new Array();
      this._aCategories = new Array();
      this._nLootBalance = 0;
      this._nTransCount = 0;
      this._nTransPerPage = 16;
      this.initTrunkPlugin();
      this.initCategories();
      this.attachMovie("soundfx_mc","success_sfx",this.getNextHighestDepth());
      this.success_sfx.init("success_transaction",false);
      var _loc4_ = 0;
      while(_loc4_ < 90000)
      {
         this._User._Trunk.addFamiliar(this.findByDBID(this._dpFamiliars,_loc4_));
         _loc4_ = _loc4_ + 1;
      }
   }
   function initTrunkPlugin(Void)
   {
      if(this._User._Trunk._TrunkPlugin == null)
      {
         this._User._Trunk.createTrunkPlugin();
      }
      this._TrunkPlugin = this._User._Trunk._TrunkPlugin;
      this._TrunkPlugin.onConnectService = utils.delegate.DelegateX.create(this,this.onConnectTrunkPlugin);
      this._TrunkPlugin.onReceiveItemsList = utils.delegate.DelegateX.create(this,this.onReceiveItemsList);
      this._TrunkPlugin.onReceiveCleaningsList = utils.delegate.DelegateX.create(this,this.onReceiveCleaningsList);
      this._TrunkPlugin.onReceiveRoomsList = utils.delegate.DelegateX.create(this,this.onReceiveRoomsList);
      this._TrunkPlugin.onReceiveFamiliarsList = utils.delegate.DelegateX.create(this,this.onReceiveFamiliarsList);
      this._TrunkPlugin.onReceiveJammersList = utils.delegate.DelegateX.create(this,this.onReceiveJammersList);
      this._TrunkPlugin.onReceiveMoodsList = utils.delegate.DelegateX.create(this,this.onReceiveMoodsList);
      this._TrunkPlugin.onReceiveLootBalance = utils.delegate.DelegateX.create(this,this.onReceiveLootBalance);
      this._TrunkPlugin.onReceiveUserTransactions = utils.delegate.DelegateX.create(this,this.onReceiveUserTransactions);
      this._TrunkPlugin.onReceiveUserTransactionsCount = utils.delegate.DelegateX.create(this,this.onReceiveUserTransactionsCount);
      this._TrunkPlugin.onReceiveSplashList = utils.delegate.DelegateX.create(this,this.onReceiveSplashList);
      this._TrunkPlugin.onReceiveBuyItem = utils.delegate.DelegateX.create(this,this.onReceiveBuyItem);
      this._TrunkPlugin.onReceiveBuyCleaning = utils.delegate.DelegateX.create(this,this.onReceiveBuyCleaning);
      this._TrunkPlugin.onReceiveBuyRoom = utils.delegate.DelegateX.create(this,this.onReceiveBuyRoom);
      this._TrunkPlugin.onReceiveBuyFamiliar = utils.delegate.DelegateX.create(this,this.onReceiveBuyFamiliar);
      this._TrunkPlugin.onReceiveBuyMood = utils.delegate.DelegateX.create(this,this.onReceiveBuyMood);
      this._TrunkPlugin.onReceiveBuyJammer = utils.delegate.DelegateX.create(this,this.onReceiveBuyJammer);
      this.sendLootBalanceRequest();
   }
   function initCategories(Void)
   {
      this._aCategories = new Array();
      this._aCategories.push(new Object({id:"items",dp:this._dpItems,name:this._MsgMng.getMsgById("trunk_cat_items"),request:{owner:this._TrunkPlugin,method:"sendItemsRequest",flag:false},buy:{owner:this._TrunkPlugin,method:"sendBuyItem"}}));
      this._aCategories.push(new Object({id:"cleanings",dp:this._dpCleanings,name:this._MsgMng.getMsgById("trunk_cat_cleanings"),request:{owner:this._TrunkPlugin,method:"sendCleaningsRequest",flag:false},buy:{owner:this._TrunkPlugin,method:"sendBuyCleaning"}}));
      this._aCategories.push(new Object({id:"familiars",dp:this._dpFamiliars,name:this._MsgMng.getMsgById("trunk_cat_familiars"),request:{owner:this._TrunkPlugin,method:"sendFamiliarsRequest",flag:false},buy:{owner:this._TrunkPlugin,method:"sendBuyFamiliar"}}));
      this._aCategories.push(new Object({id:"moods",dp:this._dpMoods,name:this._MsgMng.getMsgById("trunk_cat_moods"),request:{owner:this._TrunkPlugin,method:"sendMoodsRequest",flag:false},buy:{owner:this._TrunkPlugin,method:"sendBuyMood"}}));
      this._aCategories.push(new Object({id:"jammers",dp:this._dpJammers,name:this._MsgMng.getMsgById("trunk_cat_jammers"),request:{owner:this._TrunkPlugin,method:"sendJammersRequest",flag:false},buy:{owner:this._TrunkPlugin,method:"sendBuyJammer"}}));
   }
   function getCategoryByID(id)
   {
      var _loc3_ = this._aCategories.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(this._aCategories[_loc4_].id == id)
         {
            return this._aCategories[_loc4_];
         }
         _loc4_ += 1;
      }
   }
   function sendLootBalanceRequest(Void)
   {
      this._TrunkPlugin.sendLootBalanceRequest();
   }
   function sendTransactionsRequest(from, to)
   {
      CLogger.trace("CTrunkData::sendTransactionsRequest: " + from + " ... " + to);
      if(from == null)
      {
         this._TrunkPlugin.sendTransactionsCountRequest();
      }
      else
      {
         this._TrunkPlugin.sendTransactionsRequest(from,to);
      }
   }
   function onConnectTrunkPlugin(flag)
   {
      if(flag)
      {
         this._mcRoot.popupMng_mc.openDisconnectPopup();
         this.closePopup();
      }
   }
   function onReceiveLootBalance(xData)
   {
      var _loc3_ = parseInt(xData.attributes.b);
      if(_loc3_ != null)
      {
         if(this._nLootBalance != _loc3_ || this._nTransCount == 0)
         {
            this.sendTransactionsRequest();
         }
         this._nLootBalance = _loc3_;
         this.showLootBalance(_loc3_);
      }
   }
   function getLootBalance(Void)
   {
      return this._nLootBalance;
   }
   function onReceiveBuyItem(xData)
   {
      this.success_sfx.playSound(1);
      var _loc3_ = xData.attributes.id;
      this._mcCurrPage.onReceiveBuy();
      this.onReceiveLootBalance(xData);
      this._User._Trunk.addItem(this.findByDBID(this._dpItems,_loc3_));
   }
   function onReceiveBuyCleaning(xData)
   {
      this.success_sfx.playSound(1);
      var _loc3_ = xData.attributes.id;
      this._mcCurrPage.onReceiveBuy();
      this.onReceiveLootBalance(xData);
      this._User._Trunk.addCleaning(this.findByDBID(this._dpCleanings,_loc3_));
   }
   function onReceiveBuyRoom(xData)
   {
      this.success_sfx.playSound(1);
      var _loc3_ = xData.attributes.id;
      this._mcCurrPage.onReceiveBuy();
      this.onReceiveLootBalance(xData);
      this._User._Trunk.addRoom(this.findByDBID(this._dpRooms,_loc3_));
   }
   function onReceiveBuyFamiliar(xData)
   {
      this.success_sfx.playSound(1);
      var _loc3_ = xData.attributes.id;
      this._mcCurrPage.onReceiveBuy();
      this.onReceiveLootBalance(xData);
      this._User._Trunk.addFamiliar(this.findByDBID(this._dpFamiliars,_loc3_));
   }
   function onReceiveBuyMood(xData)
   {
      this.success_sfx.playSound(1);
      var _loc3_ = xData.attributes.id;
      this._mcCurrPage.onReceiveBuy();
      this.onReceiveLootBalance(xData);
      this._User._Trunk.addMood(this.findByDBID(this._dpMoods,_loc3_));
   }
   function onReceiveBuyJammer(xData)
   {
      this.success_sfx.playSound(1);
      var _loc3_ = xData.attributes.id;
      this._mcCurrPage.onReceiveBuy();
      this.onReceiveLootBalance(xData);
      this._User._Trunk.addJammer(this.findByDBID(this._dpJammers,_loc3_));
   }
   function findByDBID(_dp, sDBID)
   {
      var _loc3_ = _dp.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(_dp[_loc4_].dbid == sDBID)
         {
            return _dp[_loc4_];
         }
         _loc4_ += 1;
      }
   }
   function onReceiveUserTransactions(xData)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"t",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      var _loc10_;
      var _loc11_;
      var _loc12_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = _loc3_[_loc5_].attributes.id;
         _loc7_ = _loc3_[_loc5_].attributes.rid;
         _loc8_ = _loc3_[_loc5_].attributes.d;
         _loc9_ = Math.abs(parseInt(_loc3_[_loc5_].attributes.c));
         _loc10_ = parseInt(_loc3_[_loc5_].attributes.b);
         _loc11_ = this._DataMng.getTrunkData(_loc7_);
         _loc12_ = _loc11_ != null ? _loc11_.name : "";
         this._dpTransactions.addItem({id:_loc7_,dbid:_loc6_,name:_loc12_,pdate:_loc8_,cost:_loc9_,balance:_loc10_,data:_loc11_});
         _loc5_ += 1;
      }
      this._mcCurrPage.onDPUpdated(this._dpTransactions);
   }
   function onReceiveUserTransactionsCount(xData)
   {
      CLogger.trace("CTrunkData::onReceiveUserTransactionsCount: " + xData);
      var _loc3_ = parseInt(xData.attributes.c);
      if(isNaN(_loc3_))
      {
         if(this._nTransCount != _loc3_)
         {
            this._nTransCount = _loc3_;
            this._dpTransactions.removeAll();
            this._mcCurrPage.onDPUpdated(this._dpTransactions);
         }
      }
   }
   function onReceiveSplashList(xData)
   {
      this._dpSplash.removeAll();
      var _loc3_ = xData.childNodes.length;
      var _loc4_ = 0;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      var _loc10_;
      var _loc11_;
      var _loc12_;
      var _loc13_;
      var _loc14_;
      while(_loc4_ < _loc3_)
      {
         _loc5_ = xData.childNodes[_loc4_];
         _loc6_ = _loc5_.attributes.id;
         _loc7_ = _loc5_.attributes.rid;
         _loc8_ = parseInt(_loc5_.attributes.c);
         _loc9_ = _loc5_.attributes.d;
         _loc10_ = parseInt(_loc5_.attributes.dc);
         _loc11_ = parseInt(_loc5_.attributes.q);
         _loc12_ = parseInt(_loc5_.attributes.h);
         _loc13_ = this._DataMng.getTrunkData(_loc7_);
         switch(_loc5_.nodeName)
         {
            case "i":
               if(this._mcPopup.type == "wizard_lab")
               {
                  _loc14_ = this.addItem(_loc5_);
               }
               break;
            case "c":
               if(this._mcPopup.type == "wizard_lab")
               {
                  _loc14_ = this.addCleaning(_loc5_);
               }
               break;
            case "r":
               if(this._mcPopup.type == "trunk")
               {
                  _loc14_ = this.addRoom(_loc5_);
               }
               break;
            case "f":
               if(this._mcPopup.type == "trunk")
               {
                  if(this._User._Trunk.findFamiliar(_loc7_) == null)
                  {
                     _loc14_ = this.addFamiliar(_loc5_);
                  }
               }
               break;
            case "m":
               if(this._mcPopup.type == "wizard_lab" && this._User._Trunk.findMood(_loc7_) == null)
               {
                  _loc14_ = this.addMood(_loc5_);
               }
               break;
            case "j":
               if(this._mcPopup.type == "trunk")
               {
                  _loc14_ = this.addJammer(_loc5_);
               }
         }
         if(_loc14_ != null)
         {
            this._dpSplash.addItem(_loc14_);
         }
         _loc4_ += 1;
      }
      CLogger.trace("CTrunkData::onReceiveSplashList: " + this._dpSplash.length);
      this._mcCurrPage.onUpdateSplashList(this._dpSplash);
   }
   function onReceiveItemsList(xData)
   {
      this._dpItems.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"i",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this.addItem(_loc3_[_loc5_]);
         _loc5_ += 1;
      }
      this._dpItems.sortItemsBy("discount","DESC");
      this.getCategoryByID("items").request.flag = true;
      this._mcCurrPage.onDPUpdated(this._dpItems);
   }
   function addItem(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc4_ = xData.attributes.rid;
      var _loc5_ = parseInt(xData.attributes.c);
      var _loc6_ = parseInt(xData.attributes.q);
      var _loc7_ = xData.attributes.d;
      var _loc8_ = this._DataMng.getItemData(_loc4_);
      if(_loc8_ != null)
      {
         this._dpItems.addItem({id:_loc4_,dbid:_loc3_,cost:_loc5_,cnt:_loc6_,discount:_loc7_,data:_loc8_,catid:"items"});
         return this._dpItems[this._dpItems.length - 1];
      }
   }
   function onReceiveCleaningsList(xData)
   {
      this._dpCleanings.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"c",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this.addCleaning(_loc3_[_loc5_]);
         _loc5_ += 1;
      }
      this.getCategoryByID("cleanings").request.flag = true;
      this._mcCurrPage.onDPUpdated(this._dpCleanings);
   }
   function addCleaning(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc4_ = xData.attributes.rid;
      var _loc5_ = parseInt(xData.attributes.c);
      var _loc6_ = parseInt(xData.attributes.q);
      var _loc7_ = xData.attributes.d;
      var _loc8_ = this._DataMng.getItemData(_loc4_);
      if(_loc8_ != null)
      {
         this._dpCleanings.addItem({id:_loc4_,dbid:_loc3_,cost:_loc5_,cnt:_loc6_,discount:_loc7_,data:_loc8_,catid:"cleanings"});
         return this._dpCleanings[this._dpCleanings.length - 1];
      }
   }
   function onReceiveRoomsList(xData)
   {
      this._dpRooms.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"r",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this.addRoom(_loc3_[_loc5_]);
         _loc5_ += 1;
      }
      this.getCategoryByID("rooms").request.flag = true;
      this._mcCurrPage.onDPUpdated(this._dpRooms);
   }
   function addRoom(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc4_ = xData.attributes.rid;
      var _loc5_ = parseInt(xData.attributes.c);
      var _loc6_ = parseInt(xData.attributes.q);
      var _loc7_ = xData.attributes.d;
      var _loc8_ = this._DataMng.getCribRoomData(_loc4_);
      if(_loc8_ != null)
      {
         this._dpRooms.addItem({id:_loc4_,dbid:_loc3_,cost:_loc5_,cnt:_loc6_,discount:_loc7_,data:_loc8_,catid:"rooms"});
         return this._dpRooms[this._dpRooms.length - 1];
      }
   }
   function onReceiveFamiliarsList(xData)
   {
      this._dpFamiliars.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"f",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this.addFamiliar(_loc3_[_loc5_]);
         _loc5_ += 1;
      }
      this.getCategoryByID("familiars").request.flag = true;
      this._mcCurrPage.onDPUpdated(this._dpFamiliars);
   }
   function addFamiliar(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc4_ = xData.attributes.rid;
      var _loc5_ = parseInt(xData.attributes.h) * 60;
      var _loc6_ = parseInt(xData.attributes.c);
      var _loc7_ = parseInt(xData.attributes.dc);
      var _loc8_ = xData.attributes.d;
      var _loc9_ = this._DataMng.getFamiliarData(_loc4_);
      var _loc10_;
      if(_loc9_ != null)
      {
         _loc10_ = this._DataMng.getNormalFunkeyByName(this._User.getBittyByte().name).id != _loc9_.funkID ? _loc6_ : _loc7_;
         this._dpFamiliars.addItem({id:_loc4_,dbid:_loc3_,time:_loc5_,cost:_loc10_,ncost:_loc6_,dcost:_loc7_,discount:_loc8_,data:_loc9_,catid:"familiars"});
         return this._dpFamiliars[this._dpFamiliars.length - 1];
      }
   }
   function onReceiveMoodsList(xData)
   {
      this._dpMoods.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"m",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this.addMood(_loc3_[_loc5_]);
         _loc5_ += 1;
      }
      this.getCategoryByID("moods").request.flag = true;
      this._dpMoods.sortItemsBy("discount","DESC");
      this._mcCurrPage.onDPUpdated(this._dpMoods);
   }
   function addMood(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc4_ = xData.attributes.rid;
      var _loc5_ = parseInt(xData.attributes.c);
      var _loc6_ = parseInt(xData.attributes.q);
      var _loc7_ = xData.attributes.d;
      var _loc8_ = this._DataMng.getMoodData(_loc4_);
      if(_loc8_ != null)
      {
         this._dpMoods.addItem({id:_loc4_,dbid:_loc3_,cost:_loc5_,cnt:_loc6_,discount:_loc7_,data:_loc8_,catid:"moods"});
         return this._dpMoods[this._dpMoods.length - 1];
      }
   }
   function onReceiveJammersList(xData)
   {
      this._dpJammers.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"j",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this.addJammer(_loc3_[_loc5_]);
         _loc5_ += 1;
      }
      this.getCategoryByID("jammers").request.flag = true;
      this._dpJammers.sortItemsBy("discount","DESC");
      this._mcCurrPage.onDPUpdated(this._dpJammers);
   }
   function addJammer(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc4_ = xData.attributes.rid;
      var _loc5_ = parseInt(xData.attributes.c);
      var _loc6_ = parseInt(xData.attributes.q);
      var _loc7_ = xData.attributes.d;
      var _loc8_ = this._DataMng.getJammerData(_loc4_);
      if(_loc8_ != null)
      {
         this._dpJammers.addItem({id:_loc4_,dbid:_loc3_,cost:_loc5_,cnt:_loc6_,discount:_loc7_,data:_loc8_,catid:"jammers"});
         return this._dpJammers[this._dpJammers.length - 1];
      }
   }
   function showLootBalance(n)
   {
   }
   function clickOnAddLoot(Void)
   {
      this._sfxClick.playSound(1);
      var _loc3_ = String(utils.storages.CStaticStorage.getData("LOOT_URL"));
      var _loc4_ = String(utils.storages.CStaticStorage.getData("LOOT_WINDOW_SIZE"));
      var _loc5_ = _loc4_.split(":");
      if(_loc3_ != null && _loc3_ != "")
      {
         _loc3_ = this._mcRoot.Format.replaceMacros(_loc3_,[this._mcRoot.ArkOne.getUser().login,this._mcRoot.ArkOne.getUser().password]);
         this._mcRoot.Comm.sendOpenURL({w:_loc5_[0],h:_loc5_[1],id:"add_loot",url:_loc3_});
      }
   }
   function onChangeFunkey(oNewFunkey)
   {
      var _loc3_ = this._DataMng.getNormalFunkeyByName(oNewFunkey.name).id;
      var _loc4_ = this._dpFamiliars.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         this._dpFamiliars[_loc5_].cost = _loc3_ != this._dpFamiliars[_loc5_].data.funkID ? this._dpFamiliars[_loc5_].ncost : this._dpFamiliars[_loc5_].dcost;
         _loc5_ += 1;
      }
      _loc4_ = this._dpSplash.length;
      _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         if(this._dpSplash[_loc5_].catid == "familiars")
         {
            this._dpSplash[_loc5_].cost = _loc3_ != this._dpSplash[_loc5_].data.funkID ? this._dpSplash[_loc5_].ncost : this._dpSplash[_loc5_].dcost;
         }
         _loc5_ += 1;
      }
      this._mcCurrPage.onChangeFunkey(oNewFunkey);
   }
   function onClosePopup(Void)
   {
      super.onClosePopup();
   }
}
