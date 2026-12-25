class CUserList
{
   var _aUsers;
   var _mcRoot;
   function CUserList(__root)
   {
      this._mcRoot = __root;
      this.init();
   }
   function init(Void)
   {
      this._aUsers = new Array();
   }
   function getUserBy(__prop, __value)
   {
      var _loc3_ = this._aUsers.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(__value == this._aUsers[_loc2_].data[__prop])
         {
            return this._aUsers[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function deleteUserBy(__prop, __value)
   {
      var _loc3_ = this._aUsers.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(__value == this._aUsers[_loc2_].data[__prop])
         {
            this._aUsers.splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function saveUser(playerData)
   {
      var _loc4_ = playerData.gname != "" ? playerData.gname : playerData.name;
      var _loc3_ = this.getUserBy("name",playerData.name);
      if(_loc3_ == null)
      {
         this._aUsers.addItem({label:_loc4_,data:playerData});
      }
      else
      {
         _loc3_.label = _loc4_;
         _loc3_.data.gname = playerData.gname;
         _loc3_.data.password = playerData.password;
         _loc3_.data.savepassword = playerData.savepassword;
         _loc3_.data.hintQ = playerData.hintQ;
         _loc3_.data.hintA = playerData.hintA;
      }
      this.saveUsers();
   }
   function loadUsers(xData)
   {
      this._aUsers.removeAll();
      this._aUsers.addItem({label:"",data:{name:"",password:"",savepassword:0,hintQ:"",hintA:"",gname:""}});
      var _loc13_ = xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc9_;
      var _loc6_;
      var _loc12_;
      var _loc11_;
      var _loc10_;
      while(_loc3_ < _loc13_)
      {
         _loc2_ = xData.childNodes[_loc3_];
         if(_loc2_.nodeName == "user")
         {
            _loc4_ = unescape(_loc2_.attributes.name).toUpperCase();
            _loc9_ = unescape(_loc2_.attributes.password).toUpperCase();
            _loc6_ = parseInt(_loc2_.attributes.savepassword);
            _loc12_ = unescape(_loc2_.attributes.hintq).toUpperCase();
            _loc11_ = unescape(_loc2_.attributes.hinta).toUpperCase();
            _loc10_ = _loc2_.attributes.gname != null ? unescape(_loc2_.attributes.gname).toUpperCase() : "";
            this._aUsers.addItem({label:(_loc10_ != "" ? _loc10_ : _loc4_),data:{name:_loc4_,password:_loc9_,savepassword:_loc6_,hintQ:_loc12_,hintA:_loc11_,gname:_loc10_,isNew:false}});
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function saveUsers(Void)
   {
      var _loc4_ = new XML();
      var _loc5_ = _loc4_.createElement("users");
      var _loc6_ = this._aUsers.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         if(this._aUsers[_loc2_].data != null && this._aUsers[_loc2_].data.name != "")
         {
            _loc3_ = _loc4_.createElement("user");
            _loc3_.attributes.name = escape(this._aUsers[_loc2_].data.name.toUpperCase());
            _loc3_.attributes.password = escape(this._aUsers[_loc2_].data.password.toUpperCase());
            _loc3_.attributes.savepassword = this._aUsers[_loc2_].data.savepassword;
            _loc3_.attributes.hintq = escape(this._aUsers[_loc2_].data.hintQ.toUpperCase());
            _loc3_.attributes.hinta = escape(this._aUsers[_loc2_].data.hintA.toUpperCase());
            _loc3_.attributes.gname = escape(this._aUsers[_loc2_].data.gname.toUpperCase());
            _loc5_.appendChild(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc4_.appendChild(_loc5_);
      this._mcRoot.Comm.saveData("system","users",_loc4_);
   }
}
