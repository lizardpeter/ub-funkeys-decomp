class utils.xml.CXMLUtils
{
   function CXMLUtils()
   {
   }
   static function getAttributeByType(xmlNode, strAttributeName, strType, objDefaultValue)
   {
      switch(strType.toLowerCase())
      {
         case "object":
            return getAttributeAsObject(xmlNode,strAttributeName,objDefaultValue);
         case "number":
            return getAttributeAsNumber(xmlNode,strAttributeName,objDefaultValue != null ? Number(objDefaultValue) : 0);
         case "boolean":
            return getAttributeAsBoolean(xmlNode,strAttributeName,objDefaultValue != null ? Boolean(objDefaultValue) : false);
         default:
            return getAttributeAsString(xmlNode,strAttributeName,objDefaultValue != null ? String(objDefaultValue) : "");
      }
   }
   static function getAttributeAsObject(xmlNode, strAttributeName, objDefaultValue)
   {
      var _loc1_ = xmlNode.attributes[strAttributeName];
      return _loc1_ == null ? objDefaultValue : _loc1_;
   }
   static function getAttributeAsString(xmlNode, strAttributeName, strDefaultValue)
   {
      var _loc1_ = xmlNode.attributes[strAttributeName];
      return _loc1_ == null ? strDefaultValue : _loc1_;
   }
   static function getAttributeAsNumber(xmlNode, strAttributeName, numDefaultValue)
   {
      var _loc1_ = parseInt(getAttributeAsString(xmlNode,strAttributeName));
      if(isNaN(_loc1_))
      {
         return numDefaultValue;
      }
      return _loc1_;
   }
   static function getAttributeAsBoolean(xmlNode, strAttributeName, blnDefaultValue, __bln)
   {
      var _loc1_ = String(getAttributeAsString(xmlNode,strAttributeName,""));
      var _loc2_ = parseInt(_loc1_);
      if(!isNaN(_loc2_))
      {
         return Boolean(_loc2_);
      }
      return !(_loc1_ != null && _loc1_ != "") ? (blnDefaultValue == null ? null : blnDefaultValue) : _loc1_.toLowerCase() == "true";
   }
   static function findChildrenByName(xmlNode, strSearchChildName, blnIgnoreCase)
   {
      var _loc4_ = new Array();
      var _loc1_ = 0;
      var _loc2_;
      while(_loc1_ < xmlNode.childNodes.length)
      {
         _loc2_ = xmlNode.childNodes[_loc1_].nodeName;
         if(blnIgnoreCase != false)
         {
            if(_loc2_.toLowerCase() == strSearchChildName.toLowerCase())
            {
               _loc4_.push(xmlNode.childNodes[_loc1_]);
            }
         }
         else if(_loc2_ == strSearchChildName)
         {
            _loc4_.push(xmlNode.childNodes[_loc1_]);
         }
         _loc1_ = _loc1_ + 1;
      }
      return _loc4_;
   }
   static function findChildByName(xmlNode, strSearchChildName, blnIgnoreCase)
   {
      var _loc1_ = 0;
      var _loc2_;
      while(_loc1_ < xmlNode.childNodes.length)
      {
         _loc2_ = xmlNode.childNodes[_loc1_].nodeName;
         if(blnIgnoreCase != false)
         {
            if(_loc2_.toLowerCase() == strSearchChildName.toLowerCase())
            {
               return xmlNode.childNodes[_loc1_];
            }
         }
         else if(_loc2_ == strSearchChildName)
         {
            return xmlNode.childNodes[_loc1_];
         }
         _loc1_ = _loc1_ + 1;
      }
      return null;
   }
}
