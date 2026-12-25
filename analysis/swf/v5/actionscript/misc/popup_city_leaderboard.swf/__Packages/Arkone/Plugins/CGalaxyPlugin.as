class Arkone.Plugins.CGalaxyPlugin extends Arkone.CArkonePlugin
{
   function CGalaxyPlugin(a, handler, pid, bid)
   {
      super(a,handler,pid,bid);
   }
   function initialize(Void)
   {
   }
   function accept(doc)
   {
      if(doc == null)
      {
         return undefined;
      }
      var _loc3_ = doc.nodeName.toLowerCase();
      switch(_loc3_)
      {
         case "lpv":
            this.accept_lpv(doc);
            break;
         case "vsu":
            this.accept_vsu(doc);
            break;
         case "sp":
            this.accept_sp(doc);
            break;
         case "rr":
            this.accept_rr(doc);
            break;
         case "profile":
            this.accept_profile(doc);
            break;
         case "ge":
            this.accept_ge(doc);
            break;
         case "gls":
            this.accept_gls(doc);
            break;
         case "p":
            this.accept_ping(doc);
         default:
            return;
      }
   }
   function sendStatisticVersionRequest(__id)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("vsu");
      _loc3_.attributes.id = __id;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendProfileVersionRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("lpv");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendSaveProfileRequest(__cnt)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("sp");
      _loc3_.attributes.c = __cnt;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendSaveProfilePartRequest(__id, __str)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("spp");
      _loc2_.attributes.n = __id;
      _loc2_.attributes.v = __str;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendLoadProfileRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("lp");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetLeaderboardStatisticRequest(__id)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("gls");
      _loc3_.attributes.id = __id;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function accept_lpv(doc)
   {
      this.onReceiveProfileVersion(doc);
   }
   function accept_vsu(doc)
   {
      this.onReceiveStatisticVersion(doc);
   }
   function accept_sp(doc)
   {
      this.onReceiveSaveProfile(doc);
   }
   function accept_rr(doc)
   {
      this.onReceiveResults(doc);
   }
   function accept_ge(doc)
   {
      this.onReceiveGalaxyError(doc);
   }
   function accept_gls(doc)
   {
      CLogger.trace("CGalaxyPlugin::accept_gls: " + doc);
      this.onReceiveLeaderboardStatistics(doc);
   }
   function accept_ping(doc)
   {
      var _loc2_ = doc.attributes.t;
      if(_loc2_ != null)
      {
         this.setPingTimeout(Number(_loc2_));
      }
   }
   function accept_profile(doc)
   {
      this.onReceiveLoadProfile(doc);
   }
   function onReceiveResults(doc)
   {
   }
   function onReceiveSaveProfile(doc)
   {
   }
   function onReceiveLoadProfile(doc)
   {
   }
   function onReceiveGalaxyError(doc)
   {
   }
   function onReceiveProfileVersion(doc)
   {
   }
   function onReceiveLeaderboardStatistics(doc)
   {
   }
   function onReceiveStatisticVersion(doc)
   {
   }
}
