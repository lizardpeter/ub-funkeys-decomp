class Arkone.Plugins.CUserPlugin extends Arkone.CArkonePlugin
{
   function CUserPlugin(a, handler, pid, bid) /*: 6 2 5 3 4 */
   {
      super(a, handler, pid, bid);
   }
   function initialize(Void)
   {
   }
   function accept(doc)
   {
      if(doc == null)
      {
         return;
      }
      var _loc3_ = doc.nodeName.toLowerCase();
      switch(_loc3_)
      {
         case "u_gcl":
            this.rApp.accept_gcl(doc);
            break;
         case "u_gwl":
            this.rApp.accept_gwl(doc);
            break;
         case "u_gul":
            this.rApp.accept_gul(doc);
            break;
         case "u_gfl":
            this.rApp.accept_gfl(doc);
            break;
         case "u_reg":
            this.accept_reg(doc);
            break;
         case "u_sup":
            this.accept_sup(doc);
            break;
         case "u_gup":
            this.accept_gup(doc);
            break;
         case "u_gsp":
            this.accept_gsp(doc);
            break;
         case "u_gus":
            this.accept_gus(doc);
            break;
         case "u_spm":
            this.accept_spm(doc);
            break;
         case "u_gsq":
            this.accept_gsq(doc);
            break;
         case "u_acp":
            this.accept_acp(doc);
            break;
         case "u_afp":
            this.accept_afp(doc);
            break;
         case "u_rpm":
            this.accept_rpm(doc);
            break;
         case "u_gbl":
            this.accept_gbl(doc);
            break;
         case "u_abd":
            this.accept_abd(doc);
            break;
         case "u_abr":
            this.accept_abr(doc);
            break;
         case "u_dbd":
            this.accept_dbd(doc);
            break;
         case "u_dbr":
            this.accept_dbr(doc);
            break;
         case "u_fbd":
            this.accept_fbd(doc);
            break;
         case "u_ccs":
            this.accept_ccs(doc);
            break;
         case "u_cph":
            this.accept_cph(doc);
            break;
         case "u_cos":
            this.accept_cos(doc);
            break;
         case "u_gcb":
            this.accept_gcb(doc);
            break;
         case "u_gth":
            this.accept_gth(doc);
            break;
         case "u_inv":
            this.accept_inv(doc);
            break;
         case "u_inr":
            this.accept_inr(doc);
            break;
         case "u_p":
            this.accept_ping(doc);
            break;
      }
   }
   function sendGetFileList(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gfl");
      _loc3_.attributes.c = this.rUser.clientID;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetCurrencyList(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gcl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetCountryList(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gwl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetUSAStatesList(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gul");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendRegisterUserRequest(Void)
   {
      CLogger.trace("CUserPlugin::sendRegisterUserRequest:");
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("u_reg");
      _loc2_.attributes.l = this.rUser.login;
      _loc2_.attributes.p = this.rUser.password;
      _loc2_.attributes.c = this.rUser.clientID == null ? "" : this.rUser.clientID;
      _loc2_.attributes.a = this.rUser.affiliateID == null ? "" : this.rUser.affiliateID;
      _loc2_.attributes.d = this.rUser.adID == null ? "" : this.rUser.adID;
      this.rUser.email != null ? (_loc2_.attributes.e = this.rUser.email) : "";
      this.rUser.sq != null ? (_loc2_.attributes.sq = this.rUser.sq) : "";
      this.rUser.sa != null ? (_loc2_.attributes.sa = this.rUser.sa) : "";
      this.rUser.av != null ? (_loc2_.attributes.av = this.rUser.av) : "";
      this.rUser.cs != null ? (_loc2_.attributes.cs = this.rUser.cs) : "";
      this.rUser.cm != null ? (_loc2_.attributes.cm = this.rUser.cm) : "";
      this.rUser.fn != null ? (_loc2_.attributes.fn = this.rUser.fn) : "";
      this.rUser.ln != null ? (_loc2_.attributes.ln = this.rUser.ln) : "";
      this.rUser.t != null ? (_loc2_.attributes.t = this.rUser.t) : "";
      this.rUser.b != null ? (_loc2_.attributes.b = this.rUser.b) : "";
      this.rUser.g != null ? (_loc2_.attributes.g = this.rUser.g) : "";
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendSaveProfileRequest(Void)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("u_sup");
      this.rUser.login != null ? (_loc2_.attributes.l = this.rUser.login) : "";
      this.rUser.password != null ? (_loc2_.attributes.p = this.rUser.password) : "";
      this.rUser.clientID != null ? (_loc2_.attributes.c = this.rUser.clientID) : "";
      this.rUser.affiliateID != null ? (_loc2_.attributes.a = this.rUser.affiliateID) : "";
      this.rUser.adID != null ? (_loc2_.attributes.d = this.rUser.adID) : "";
      this.rUser.email != null ? (_loc2_.attributes.e = this.rUser.email) : "";
      this.rUser.sq != null ? (_loc2_.attributes.sq = this.rUser.sq) : "";
      this.rUser.sa != null ? (_loc2_.attributes.sa = this.rUser.sa) : "";
      this.rUser.av != null ? (_loc2_.attributes.av = this.rUser.av) : "";
      this.rUser.cs != null ? (_loc2_.attributes.cs = this.rUser.cs) : "";
      this.rUser.cm != null ? (_loc2_.attributes.cm = this.rUser.cm) : "";
      this.rUser.fn != null ? (_loc2_.attributes.fn = this.rUser.fn) : "";
      this.rUser.ln != null ? (_loc2_.attributes.ln = this.rUser.ln) : "";
      this.rUser.t != null ? (_loc2_.attributes.t = this.rUser.t) : "";
      this.rUser.b != null ? (_loc2_.attributes.b = this.rUser.b) : "";
      this.rUser.g != null ? (_loc2_.attributes.g = this.rUser.g) : "";
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendGetFullProfileRquest(Void)
   {
      CLogger.trace("CArkoneUserPlugin::sendGetFullProfileRquest:");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gup");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetShortProfileRquest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gsp");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetUserStatsRquest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gus");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendSecureQuestionRquest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gsq");
      _loc3_.attributes.l = this.rUser.login;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendChangingPasswordRquest(oParams)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("u_acp");
      _loc2_.attributes.l = oParams.name;
      _loc2_.attributes.p = oParams.newpassword;
      _loc2_.attributes.o = oParams.oldpassword;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendForgottenPasswordRquest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_afp");
      _loc3_.attributes.l = this.rUser.login;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendBuddyListRequest(Void)
   {
      CLogger.trace("CArkoneUserPlugin::sendBuddyListRequest:");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gbl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendAddBuddy(arg)
   {
      if(arg == null)
      {
         return;
      }
      var _loc4_ = new XML();
      var _loc3_ = _loc4_.createElement("u_abd");
      if(typeof arg == "number")
      {
         _loc3_.attributes.b = arg;
      }
      else if(typeof arg == "string")
      {
         _loc3_.attributes.n = arg;
      }
      else
      {
         return;
      }
      _loc4_.appendChild(_loc3_);
      this.send2server(_loc4_);
   }
   function sendAddBuddyResponse(arg, answer, reason)
   {
      if(arg == null || answer == null)
      {
         return;
      }
      var _loc4_ = new XML();
      var _loc2_ = _loc4_.createElement("u_abr");
      if(typeof arg == "number")
      {
         _loc2_.attributes.b = arg;
      }
      else if(typeof arg == "string")
      {
         _loc2_.attributes.n = arg;
      }
      else
      {
         return;
      }
      _loc2_.attributes.r = answer;
      if(reason != null && reason != "")
      {
         _loc2_.attributes.a = reason;
      }
      _loc4_.appendChild(_loc2_);
      this.send2server(_loc4_);
   }
   function sendDeleteBuddy(id, name)
   {
      if(id == null || name == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_dbd");
      _loc3_.attributes.b = id;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendDeleteBuddyResponse(id, name, answer) /*: 7 5 4 6 */
   {
      if(id == null || name == null || answer == null)
      {
         return;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("u_dbr");
      _loc2_.attributes.b = id;
      _loc2_.attributes.n = name;
      _loc2_.attributes.r = Number(answer);
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendChangeChatStatus(_s)
   {
      if(_s == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_ccs");
      _loc3_.attributes.s = _s;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendChangePhoneStatus(_s)
   {
      if(_s == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_cph");
      _loc3_.attributes.ph = _s;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendChangeFlagRequest(_id, _bf, _cf)
   {
      if(_id == null || _bf == null || _cf == null)
      {
         return;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("u_fbd");
      _loc2_.attributes.b = _id;
      _loc2_.attributes.bf = _bf;
      _loc2_.attributes.cf = _cf;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendPrivateMsg(_toUserID, _msg)
   {
      CLogger.trace("CUserPlugin::sendPrivateMsg: " + _toUserID + " msg=" + _msg);
      if(_toUserID == null || _msg == null || _msg == "")
      {
         return;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("u_spm");
      _loc2_.attributes.f = this.rUser.userId;
      _loc2_.attributes.t = _toUserID;
      _loc2_.attributes.m = _msg;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendInvitation(_toUserId, _args) /*: 7 6 2 */
   {
      if(_toUserId == null)
      {
         return;
      }
      CLogger.trace("CUserPlugin::sendInvitation: " + _toUserId + " _args=" + _args);
      if(_toUserId == null)
      {
         return;
      }
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("u_inv");
      _loc3_.attributes.f = this.rUser.userId;
      _loc3_.attributes.t = _toUserId;
      if(_args != null)
      {
         for(var _loc4_ in _args)
         {
            if(_loc4_ != null)
            {
               _loc3_.attributes[_loc4_] = _args[_loc4_];
            }
         }
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendInvitationResponse(_userId, answer, _args)
   {
      if(_userId == null || answer == null)
      {
         return;
      }
      CLogger.trace("CUserPlugin::sendInvitationResponse: " + _userId + " _args=" + _args);
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("u_inr");
      _loc3_.attributes.f = _userId;
      _loc3_.attributes.t = this.rUser.userId;
      _loc3_.attributes.a = answer;
      if(_args != null)
      {
         for(var _loc4_ in _args)
         {
            if(_loc4_ != null)
            {
               CLogger.trace("CUserPlugin::sendInvitationResponse: arg=" + _loc4_);
               _loc3_.attributes[_loc4_] = _args[_loc4_];
            }
         }
      }
      _loc5_.appendChild(_loc3_);
      this.send2server(_loc5_);
   }
   function sendGetBalance(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("u_gcb");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendGetTransactionHistory(Void)
   {
   }
   function accept_ping(doc)
   {
      var _loc2_ = doc.attributes.t;
      if(_loc2_ != null)
      {
         this.setPingTimeout(Number(_loc2_));
      }
   }
   function accept_reg(doc)
   {
      CLogger.trace("CUserPlugin::accept_reg: " + doc);
      var _loc3_ = doc.attributes.r;
      switch(_loc3_)
      {
         case "0":
            this.rUser.userId = doc.attributes.u;
            break;
         case "1":
            break;
         case "2":
            break;
         case "3":
            break;
         case "4":
            break;
         case "5":
            break;
         case "90":
            break;
         case "99":
            break;
      }
      this.onUserRegistrate(doc);
   }
   function accept_sup(doc)
   {
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "0":
            break;
         case "1":
            break;
         case "2":
            break;
         case "3":
            break;
      }
      this.onProfileUpdate(doc);
   }
   function accept_spm(doc)
   {
      var _loc3_ = doc.attributes.r;
      switch(_loc3_)
      {
         case "0":
            this.onReceivePrivateMsg(doc);
            break;
         case "1":
            this.onReceivePrivateMsg(doc);
            break;
         case "2":
            this.onReceivePrivateMsg(doc);
            break;
         case "3":
            break;
         case "99":
            break;
      }
   }
   function accept_gup(doc)
   {
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "0":
            break;
      }
      this.onReceiveUserProfile(doc);
   }
   function accept_gsp(doc)
   {
      var _loc1_ = doc.attributes.r;
      switch(_loc1_)
      {
         case "0":
            break;
      }
   }
   function accept_gus(doc)
   {
      var _loc1_ = doc.attributes.r;
      switch(_loc1_)
      {
         case "0":
            break;
      }
   }
   function accept_gsq(doc)
   {
      var _loc1_ = doc.attributes.r;
      switch(_loc1_)
      {
         case "0":
            break;
         case "1":
            break;
         case "99":
            break;
      }
   }
   function accept_acp(doc)
   {
      this.onReceiveChangingPassword(doc);
   }
   function accept_afp(doc)
   {
      var _loc1_ = doc.attributes.r;
      switch(_loc1_)
      {
         case "0":
            break;
         case "1":
            break;
         case "2":
            break;
      }
   }
   function accept_rpm(doc)
   {
      this.onReceivePrivateMsg(doc);
   }
   function accept_gbl(doc)
   {
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "0":
            break;
         case "1":
            break;
      }
      this.onReceiveBuddyList(doc);
   }
   function accept_abd(doc)
   {
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "0":
            break;
         case "1":
            break;
         case "2":
            break;
         case "3":
            break;
      }
      this.onReceiveAddBuddy(doc);
   }
   function accept_abr(doc)
   {
      this.onReceiveAddBuddyRequest(doc);
   }
   function accept_dbd(doc)
   {
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "0":
            break;
         case "1":
            break;
         case "2":
            break;
         case "90":
            break;
      }
      this.onReceiveDeleteBuddy(doc);
   }
   function accept_dbr(doc)
   {
      this.onReceiveDeleteBuddyRequest(doc);
   }
   function accept_fbd(doc)
   {
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "0":
            break;
         case "1":
            break;
         case "2":
            break;
         case "90":
            break;
      }
      this.onReceiveFlagBuddy(doc);
   }
   function accept_ccs(doc)
   {
      this.onReceiveChatStatusBuddy(doc);
   }
   function accept_cph(doc)
   {
      this.onReceiveChangePhoneStatus(doc);
   }
   function accept_cos(doc)
   {
      this.onReceiveOnlineStatusBuddy(doc);
   }
   function accept_inv(doc)
   {
      this.onReceiveInvitation(doc);
   }
   function accept_inr(doc)
   {
      this.onReceiveInvitationResponse(doc);
   }
   function accept_gcb(doc)
   {
   }
   function accept_gth(doc)
   {
   }
   function onUserRegistrate(doc)
   {
   }
   function onProfileUpdate(doc)
   {
   }
   function onReceiveUserProfile(doc)
   {
   }
   function onReceiveBuddyList(doc)
   {
   }
   function onReceiveAddBuddy(doc)
   {
   }
   function onReceiveAddBuddyRequest(doc)
   {
   }
   function onReceiveDeleteBuddy(doc)
   {
   }
   function onReceiveDeleteBuddyRequest(doc)
   {
   }
   function onReceiveFlagBuddy(doc)
   {
   }
   function onReceiveChatStatusBuddy(doc)
   {
   }
   function onReceiveChangePhoneStatus(doc)
   {
   }
   function onReceiveOnlineStatusBuddy(doc)
   {
   }
   function onReceivePrivateMsg(doc)
   {
   }
   function onReceiveInvitation(doc)
   {
   }
   function onReceiveInvitationResponse(doc)
   {
   }
   function onReceiveChangingPassword(doc)
   {
   }
}
