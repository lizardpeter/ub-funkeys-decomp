package com.arkadium.worms.game
{
   import flash.utils.getDefinitionByName;
   import flash.xml.*;
   
   internal class Utility
   {
      
      internal var _aLikeleyhood:Array;
      
      public function Utility()
      {
         super();
      }
      
      internal function shuffleDeck(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = param1.slice(0);
         var _loc5_:* = _loc4_.length;
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_)
         {
            _loc2_ = _loc4_[_loc6_];
            _loc3_ = getRandom(0,_loc5_);
            _loc4_[_loc6_] = _loc4_[_loc3_];
            _loc4_[_loc3_] = _loc2_;
            _loc6_++;
         }
         return _loc4_;
      }
      
      internal function setLikelyhood(param1:*, param2:*) : *
      {
         var _loc3_:* = _aLikeleyhood.length;
         var _loc4_:* = _loc3_;
         while(_loc4_ < _loc3_ + param2)
         {
            _aLikeleyhood[_loc4_] = param1;
            _loc4_++;
         }
         _aLikeleyhood = shuffleDeck(_aLikeleyhood);
      }
      
      internal function getLikelyhood() : *
      {
         return _aLikeleyhood[getRandom(0,_aLikeleyhood.length)];
      }
      
      public function loadXMLVarsToObject(param1:XMLNode, param2:Object) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:Number = NaN;
         var _loc8_:Class = null;
         if(param1.firstChild.firstChild != null)
         {
            _loc4_ = new LevelData();
            _loc5_ = "com.arkadium.worms.game.";
            if(param1.nodeName == "ignoreMeContainer")
            {
               _loc3_ = param2;
            }
            else
            {
               _loc8_ = getDefinitionByName(_loc5_ + param1.nodeName) as Class;
               _loc3_ = new _loc8_();
            }
            _loc6_ = param1.childNodes;
            _loc7_ = 0;
            while(_loc7_ < 1000 && _loc6_[_loc7_] != undefined)
            {
               if(_loc6_[_loc7_].firstChild.firstChild != undefined)
               {
                  loadXMLVarsToObject(_loc6_[_loc7_],_loc3_);
               }
               else if(_loc6_[_loc7_].attributes.type == "Number")
               {
                  _loc3_[_loc6_[_loc7_].nodeName] = Number(_loc6_[_loc7_].firstChild.nodeValue);
               }
               else if(_loc6_[_loc7_].attributes.type == "Boolean")
               {
                  _loc3_[_loc6_[_loc7_].nodeName] = Boolean(Number(_loc6_[_loc7_].firstChild.nodeValue));
               }
               else if(_loc6_[_loc7_].attributes.type == "Array")
               {
                  _loc3_[_loc6_[_loc7_].nodeName] = new Array();
                  _loc3_[_loc6_[_loc7_].nodeName] = _loc6_[_loc7_].firstChild.nodeValue.split(",");
               }
               else
               {
                  _loc3_[_loc6_[_loc7_].nodeName] = _loc6_[_loc7_].firstChild.nodeValue;
               }
               _loc7_++;
            }
            if(_loc3_ != param2)
            {
               param2["_a" + param1.nodeName].push(_loc3_);
            }
         }
         else
         {
            trace("has simple data first?");
         }
      }
      
      public function getRandom(param1:Number, param2:Number) : Number
      {
         return Math.floor(Math.random() * (param2 - param1 + 1) + param1);
      }
      
      internal function resizeThisTextField(param1:*, param2:*) : *
      {
         var _loc3_:* = param1.width;
         var _loc4_:* = param1.height;
         var _loc5_:* = param1.getTextFormat();
         while(param1.textHeight > _loc4_ - 10 && _loc5_.size > param2 - 10)
         {
            --_loc5_.size;
            param1.setTextFormat(_loc5_);
         }
         while(param1.textWidth > _loc3_ && _loc5_.size > param2)
         {
            --_loc5_.size;
            param1.setTextFormat(_loc5_);
         }
      }
      
      internal function clearLikelyhood() : *
      {
         _aLikeleyhood = new Array();
      }
      
      public function parseVarsToNewObjects(param1:XML, param2:Object) : *
      {
         var _loc3_:* = new XMLDocument();
         _loc3_.ignoreWhite = true;
         _loc3_.parseXML(param1.toXMLString());
         loadXMLVarsToObject(_loc3_.firstChild,param2);
      }
   }
}

