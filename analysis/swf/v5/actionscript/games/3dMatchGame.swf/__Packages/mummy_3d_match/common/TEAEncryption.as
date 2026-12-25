class mummy_3d_match.common.TEAEncryption extends mummy_3d_match.common.EncryptionPlugin
{
   function TEAEncryption()
   {
      super.registerAlgorithm(this,"TEA_ENCRYPTION");
   }
   function encrypt(sSourceString, sSourceKey)
   {
      return this.TEAEncrypt(sSourceString,sSourceKey);
   }
   function decryptAndParse(lDecryptionObject_obj, sSourceString, sSourceKey)
   {
      super.parseVariables(lDecryptionObject_obj,this.TEADecrypt(sSourceString,sSourceKey));
   }
   function TEAEncrypt(src, key)
   {
      var _loc3_ = this.charsToLongs(this.strToChars(src));
      var _loc10_ = this.charsToLongs(this.strToChars(key));
      var _loc8_ = _loc3_.length;
      if(_loc8_ == 0)
      {
         return "";
      }
      if(_loc8_ == 1)
      {
         _loc3_[_loc8_++] = 0;
      }
      var _loc4_ = _loc3_[_loc8_ - 1];
      var _loc5_ = _loc3_[0];
      var _loc12_ = 2654435769;
      var _loc13_ = 4294967295;
      var _loc6_;
      var _loc9_;
      var _loc11_ = Math.floor(6 + 52 / _loc8_);
      var _loc7_ = 0;
      var _loc14_ = 0;
      var _loc2_;
      while(_loc11_-- > 0)
      {
         _loc7_ += _loc12_;
         _loc7_ >>>= 0;
         _loc9_ = _loc7_ >>> 2 & 3;
         _loc2_ = 0;
         while(_loc2_ < _loc8_ - 1)
         {
            _loc5_ = _loc3_[_loc2_ + 1];
            _loc6_ = (_loc4_ >>> 5 ^ _loc5_ << 2) + (_loc5_ >>> 3 ^ _loc4_ << 4) ^ (_loc7_ ^ _loc5_) + (_loc10_[_loc2_ & 3 ^ _loc9_] ^ _loc4_);
            _loc6_ >>>= 0;
            _loc3_[_loc2_] += _loc6_;
            _loc3_[_loc2_] >>>= 0;
            _loc4_ = _loc3_[_loc2_];
            _loc2_ = _loc2_ + 1;
         }
         _loc5_ = _loc3_[0];
         _loc6_ = (_loc4_ >>> 5 ^ _loc5_ << 2) + (_loc5_ >>> 3 ^ _loc4_ << 4) ^ (_loc7_ ^ _loc5_) + (_loc10_[_loc2_ & 3 ^ _loc9_] ^ _loc4_);
         _loc6_ >>>= 0;
         _loc3_[_loc8_ - 1] += _loc6_;
         _loc3_[_loc8_ - 1] >>>= 0;
         _loc4_ = _loc3_[_loc8_ - 1];
      }
      return this.charsToHex(this.longsToChars(_loc3_));
   }
   function TEADecrypt(src, key)
   {
      var _loc5_ = this.charsToLongs(this.hexToChars(src));
      var _loc10_ = this.charsToLongs(this.strToChars(key));
      var _loc9_ = _loc5_.length;
      if(_loc9_ == 0)
      {
         return "";
      }
      var _loc3_ = _loc5_[_loc9_ - 1];
      var _loc4_ = _loc5_[0];
      var _loc11_ = 2654435769;
      var _loc7_;
      var _loc8_;
      var _loc12_ = Math.floor(6 + 52 / _loc9_);
      var _loc6_ = _loc12_ * _loc11_;
      var _loc2_;
      var _loc0_;
      while(_loc6_ != 0)
      {
         _loc8_ = _loc6_ >>> 2 & 3;
         _loc2_ = _loc9_ - 1;
         while(_loc2_ > 0)
         {
            _loc3_ = _loc5_[_loc2_ - 1];
            _loc7_ = (_loc3_ >>> 5 ^ _loc4_ << 2) + (_loc4_ >>> 3 ^ _loc3_ << 4) ^ (_loc6_ ^ _loc4_) + (_loc10_[_loc2_ & 3 ^ _loc8_] ^ _loc3_);
            _loc4_ = _loc5_[_loc2_] -= _loc7_;
            _loc2_ = _loc2_ - 1;
         }
         _loc3_ = _loc5_[_loc9_ - 1];
         _loc7_ = (_loc3_ >>> 5 ^ _loc4_ << 2) + (_loc4_ >>> 3 ^ _loc3_ << 4) ^ (_loc6_ ^ _loc4_) + (_loc10_[_loc2_ & 3 ^ _loc8_] ^ _loc3_);
         _loc4_ = _loc5_[0] -= _loc7_;
         _loc6_ -= _loc11_;
      }
      return this.charsToStr(this.longsToChars(_loc5_));
   }
   function charsToLongs(chars)
   {
      var _loc3_ = new Array(Math.ceil(chars.length / 4));
      var _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         _loc3_[_loc1_] = chars[_loc1_ * 4] + (chars[_loc1_ * 4 + 1] << 8) + (chars[_loc1_ * 4 + 2] << 16) + (chars[_loc1_ * 4 + 3] << 24);
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
   function longsToChars(longs)
   {
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < longs.length)
      {
         _loc3_.push(longs[_loc1_] & 0xFF,longs[_loc1_] >>> 8 & 0xFF,longs[_loc1_] >>> 16 & 0xFF,longs[_loc1_] >>> 24 & 0xFF);
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
   function charsToHex(chars)
   {
      var _loc4_ = new String("");
      var _loc3_ = new Array("0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f");
      var _loc1_ = 0;
      while(_loc1_ < chars.length)
      {
         _loc4_ += _loc3_[chars[_loc1_] >> 4] + _loc3_[chars[_loc1_] & 0x0F];
         _loc1_ = _loc1_ + 1;
      }
      return _loc4_;
   }
   function hexToChars(hex)
   {
      var _loc3_ = new Array();
      var _loc1_ = hex.substr(0,2) != "0x" ? 0 : 2;
      while(_loc1_ < hex.length)
      {
         _loc3_.push(parseInt(hex.substr(_loc1_,2),16));
         _loc1_ += 2;
      }
      return _loc3_;
   }
   function charsToStr(chars)
   {
      var _loc3_ = new String("");
      var _loc1_ = 0;
      while(_loc1_ < chars.length)
      {
         _loc3_ += String.fromCharCode(chars[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
   function strToChars(str)
   {
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < str.length)
      {
         _loc3_.push(str.charCodeAt(_loc1_));
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
}
