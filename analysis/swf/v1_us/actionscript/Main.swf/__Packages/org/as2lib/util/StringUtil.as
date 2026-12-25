class org.as2lib.util.StringUtil extends org.as2lib.core.BasicClass
{
   function StringUtil(Void)
   {
      super();
   }
   static function replace(string, what, to)
   {
      return string.split(what).join(to);
   }
   static function trim(string)
   {
      return leftTrim(rightTrim(string));
   }
   static function leftTrim(string)
   {
      return leftTrimForChars(string,"\n\t\n ");
   }
   static function rightTrim(string)
   {
      return rightTrimForChars(string,"\n\t\n ");
   }
   static function leftTrimForChars(string, chars)
   {
      var _loc1_ = 0;
      var _loc3_ = string.length;
      while(_loc1_ < _loc3_ && chars.indexOf(string.charAt(_loc1_)) >= 0)
      {
         _loc1_ = _loc1_ + 1;
      }
      return _loc1_ <= 0 ? string : string.substr(_loc1_,_loc3_);
   }
   static function rightTrimForChars(string, chars)
   {
      var _loc3_ = 0;
      var _loc1_ = string.length - 1;
      while(_loc3_ < _loc1_ && chars.indexOf(string.charAt(_loc1_)) >= 0)
      {
         _loc1_ = _loc1_ - 1;
      }
      return _loc1_ < 0 ? string : string.substr(_loc3_,_loc1_ + 1);
   }
   static function leftTrimForChar(string, char)
   {
      if(char.length != 1)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("The Second Attribute char [" + char + "] must exactly one character.",this,arguments);
      }
      return leftTrimForChars(string,char);
   }
   static function rightTrimForChar(string, char)
   {
      if(char.length != 1)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("The Second Attribute char [" + char + "] must exactly one character.",this,arguments);
      }
      return rightTrimForChars(string,char);
   }
   static function checkEmail(string)
   {
      if(string.length < 6)
      {
         return false;
      }
      if(string.split("@").length > 2 || string.indexOf("@") < 0)
      {
         return false;
      }
      if(string.lastIndexOf("@") > string.lastIndexOf("."))
      {
         return false;
      }
      if(string.lastIndexOf(".") > string.length - 3)
      {
         return false;
      }
      if(string.lastIndexOf(".") <= string.lastIndexOf("@") + 1)
      {
         return false;
      }
      return true;
   }
   static function assureLength(string, length)
   {
      if(length < 0 || !length && length !== 0)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("The given length [" + length + "] has to be bigger or equals 0.",this,arguments);
      }
      return string.length >= length;
   }
   static function contains(string, chars)
   {
      if(chars == null || string == null)
      {
         return false;
      }
      var _loc1_ = chars.length - 1;
      while(_loc1_ >= 0)
      {
         if(string.indexOf(chars.charAt(_loc1_)) >= 0)
         {
            return true;
         }
         _loc1_ = _loc1_ - 1;
      }
      return false;
   }
   static function startsWith(string, searchString)
   {
      if(string.indexOf(searchString) == 0)
      {
         return true;
      }
      return false;
   }
   static function endsWith(string, searchString)
   {
      if(string.lastIndexOf(searchString) == string.length - searchString.length)
      {
         return true;
      }
      return false;
   }
   static function addSpaceIndent(string, size)
   {
      if(string == null)
      {
         string = "";
      }
      if(size < 0)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("The given size has to be bigger or equals null.",this,arguments);
      }
      var indentString = multiply(" ",size);
      return indentString + replace(string,"\n","\n" + indentString);
   }
   static function multiply(string, factor)
   {
      var _loc2_ = "";
      var _loc1_ = factor;
      while(_loc1_ > 0)
      {
         _loc2_ += string;
         _loc1_ = _loc1_ - 1;
      }
      return _loc2_;
   }
   static function ucFirst(string)
   {
      return string.charAt(0).toUpperCase() + string.substr(1);
   }
   static function ucWords(string)
   {
      var _loc2_ = string.split(" ");
      var _loc3_ = _loc2_.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_)
      {
         _loc2_[_loc1_] = ucFirst(_loc2_[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
      return _loc2_.join(" ");
   }
}
