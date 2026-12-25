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
            return utils.xml.CXMLUtils.getAttributeAsObject(xmlNode, strAttributeName, objDefaultValue);
            break;
         case "number":
            return utils.xml.CXMLUtils.getAttributeAsNumber(xmlNode, strAttributeName, objDefaultValue == null ? 0 : Number(objDefaultValue));
            break;
         case "boolean":
            return utils.xml.CXMLUtils.getAttributeAsBoolean(xmlNode, strAttributeName, objDefaultValue == null ? false : Boolean(objDefaultValue));
            break;
         default:
            return utils.xml.CXMLUtils.getAttributeAsString(xmlNode, strAttributeName, objDefaultValue == null ? "" : String(objDefaultValue));
            break;
      }
   }
   static function getAttributeAsObject(xmlNode, strAttributeName, objDefaultValue) /*: 5 3 4 2 */
   {
      var _loc1_ = xmlNode.attributes[strAttributeName];
      return _loc1_ != null ? _loc1_ : objDefaultValue;
   }
   static function getAttributeAsString(xmlNode, strAttributeName, strDefaultValue) /*: 5 2 4 3 */
   {
      var _loc1_ = xmlNode.attributes[strAttributeName];
      return _loc1_ != null ? _loc1_ : strDefaultValue;
   }
   static function getAttributeAsNumber(xmlNode, strAttributeName, numDefaultValue) /*: 5 3 4 2 */
   {
      var _loc1_ = parseInt(utils.xml.CXMLUtils.getAttributeAsString(xmlNode, strAttributeName));
      if(isNaN(_loc1_))
      {
         return numDefaultValue;
      }
      return _loc1_;
   }
   static function getAttributeAsBoolean(xmlNode, strAttributeName, blnDefaultValue, __bln)
   {
      var _loc1_ = String(utils.xml.CXMLUtils.getAttributeAsString(xmlNode, strAttributeName, ""));
      var _loc2_ = parseInt(_loc1_);
      if(!isNaN(_loc2_))
      {
         return Boolean(_loc2_);
      }
      return _loc1_ != null && _loc1_ != "" ? _loc1_.toLowerCase() == "true" : blnDefaultValue != null ? blnDefaultValue : null;
   }
   static function findChildrenByName(xmlNode, strSearchChildName, blnIgnoreCase)
   {
      var _loc4_ = new Array();
      for(var _loc1_ = 0; _loc1_ < xmlNode.childNodes.length; _loc1_++)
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
      }
      return _loc4_;
   }
   static function findChildByName(xmlNode, strSearchChildName, blnIgnoreCase)
   {
      for(var _loc1_ = 0; _loc1_ < xmlNode.childNodes.length; _loc1_++)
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
      }
      return null;
   }
}
