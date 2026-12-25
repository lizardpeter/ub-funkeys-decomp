class Arkone.Plugins.CTrunkPlugin extends Arkone.CArkonePlugin
{
   function CTrunkPlugin(a, handler, pid, bid)
   {
      super(a,handler,pid,bid);
   }
   function initialize(Void)
   {
   }
   function accept(doc)
   {
      CLogger.trace("CTrunkPlugin::accept: " + doc);
      if(doc == null)
      {
         return undefined;
      }
      var _loc3_ = doc.nodeName.toLowerCase();
      switch(_loc3_)
      {
         case "gil":
            this.accept_gil(doc);
            break;
         case "gcl":
            this.accept_gcl(doc);
            break;
         case "grl":
            this.accept_grl(doc);
            break;
         case "gfl":
            this.accept_gfl(doc);
            break;
         case "gjl":
            this.accept_gjl(doc);
            break;
         case "gml":
            this.accept_gml(doc);
            break;
         case "glb":
            this.accept_glb(doc);
            break;
         case "gut":
            this.accept_gut(doc);
            break;
         case "gutc":
            this.accept_gutc(doc);
            break;
         case "gsl":
            this.accept_gsl(doc);
            break;
         case "te":
            this.accept_te(doc);
            break;
         case "bi":
            this.accept_bi(doc);
            break;
         case "bc":
            this.accept_bc(doc);
            break;
         case "br":
            this.accept_br(doc);
            break;
         case "bf":
            this.accept_bf(doc);
            break;
         case "bm":
            this.accept_bm(doc);
            break;
         case "bj":
            this.accept_bj(doc);
            break;
         case "bc":
            this.accept_bc(doc);
            break;
         case "gua":
            this.accept_gua(doc);
            break;
         case "p":
         default:
            return;
      }
   }
   function sendItemsRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gil");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendCleaningsRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gcl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendRoomsRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("grl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendFamiliarsRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gfl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendJammersRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gjl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendMoodsRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gml");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendLootBalanceRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("glb");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendTransactionsRequest(from, to)
   {
      CLogger.trace("CTrunkPlugin::sendTransactionsRequest: " + from + " > " + to);
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("gut");
      _loc2_.attributes.f = from;
      _loc2_.attributes.t = to;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendTransactionsCountRequest(Void)
   {
      CLogger.trace("CTrunkPlugin::sendTransactionsCountRequest: ");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gutc");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendSplashListRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gsl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendBuyItem(oParams)
   {
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("bi");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendBuyCleaning(oParams)
   {
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("bc");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendBuyRoom(oParams)
   {
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("br");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendBuyFamiliar(oParams)
   {
      CLogger.trace("CTrunkPlugin::sendBuyFamiliar: ");
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("bf");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendBuyMood(oParams)
   {
      CLogger.trace("CTrunkPlugin::sendBuyMood: ");
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("bm");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendBuyJammer(oParams)
   {
      CLogger.trace("CTrunkPlugin::sendBuyJammer: ");
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("bj");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendAssetParam(oParams)
   {
      CLogger.trace("CTrunkPlugin::sendAssetParam: ");
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("asp");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendGetUserAssetRequest(Void)
   {
      CLogger.trace("CTrunkPlugin::sendGetUserAssetRequest: ");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gua");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function accept_gil(doc)
   {
      this.onReceiveItemsList(doc);
   }
   function accept_gcl(doc)
   {
      this.onReceiveCleaningsList(doc);
   }
   function accept_grl(doc)
   {
      this.onReceiveRoomsList(doc);
   }
   function accept_gfl(doc)
   {
      this.onReceiveFamiliarsList(doc);
   }
   function accept_gjl(doc)
   {
      this.onReceiveJammersList(doc);
   }
   function accept_gml(doc)
   {
      this.onReceiveMoodsList(doc);
   }
   function accept_glb(doc)
   {
      this.onReceiveLootBalance(doc);
   }
   function accept_gut(doc)
   {
      this.onReceiveUserTransactions(doc);
   }
   function accept_gutc(doc)
   {
      this.onReceiveUserTransactionsCount(doc);
   }
   function accept_gsl(doc)
   {
      this.onReceiveSplashList(doc);
   }
   function accept_te(doc)
   {
      this.onReceiveTransactionError(doc);
   }
   function accept_bc(doc)
   {
      this.onReceiveBuyCleaning(doc);
   }
   function accept_br(doc)
   {
      this.onReceiveBuyRoom(doc);
   }
   function accept_bi(doc)
   {
      this.onReceiveBuyItem(doc);
   }
   function accept_bf(doc)
   {
      this.onReceiveBuyFamiliar(doc);
   }
   function accept_bm(doc)
   {
      this.onReceiveBuyMood(doc);
   }
   function accept_bj(doc)
   {
      this.onReceiveBuyJammer(doc);
   }
   function accept_gua(doc)
   {
      this.onReceiveUserAsset(doc);
   }
   function onReceiveItemsList(doc)
   {
   }
   function onReceiveCleaningsList(doc)
   {
   }
   function onReceiveRoomsList(doc)
   {
   }
   function onReceiveFamiliarsList(doc)
   {
   }
   function onReceiveJammersList(doc)
   {
   }
   function onReceiveMoodsList(doc)
   {
   }
   function onReceiveTransactionError(doc)
   {
   }
   function onReceiveLootBalance(doc)
   {
   }
   function onReceiveUserTransactions(doc)
   {
   }
   function onReceiveUserTransactionsCount(doc)
   {
   }
   function onReceiveSplashList(doc)
   {
   }
   function onReceiveBuyItem(doc)
   {
   }
   function onReceiveBuyCleaning(doc)
   {
   }
   function onReceiveBuyRoom(doc)
   {
   }
   function onReceiveBuyFamiliar(doc)
   {
   }
   function onReceiveBuyMood(doc)
   {
   }
   function onReceiveBuyJammer(doc)
   {
   }
   function onReceiveUserAsset(doc)
   {
   }
}
