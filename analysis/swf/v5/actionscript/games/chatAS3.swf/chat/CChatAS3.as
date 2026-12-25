package chat
{
   import flash.display.*;
   import flash.events.*;
   import flash.filters.*;
   import flash.text.*;
   import flash.utils.*;
   
   [SWF(width="800",height="600",backgroundColor="#ffffff",frameRate="30")]
   public class CChatAS3 extends MovieClip
   {
      
      private var categoryArr:XMLList;
      
      private var currentWindow:CMenuAS3;
      
      private var oUserCrd:Object = new Object();
      
      private var chatData:XML;
      
      private var Comm:CCommunicatorAS3;
      
      private var oMainCrd:Object = new Object();
      
      private var oOppCrd:Object = new Object();
      
      private var lastMessNum:int;
      
      private var currentMessNum:int;
      
      public function CChatAS3()
      {
         super();
         currentMessNum = 0;
         lastMessNum = 0;
      }
      
      private function showBubble(param1:String, param2:Object) : void
      {
         if(param2 == oUserCrd)
         {
            Comm.sendChatMessage(param1);
         }
         param1 = param1.substr(3,param1.length);
         var _loc3_:MovieClip = new MovieClip();
         var _loc4_:TextField = new TextField();
         setDefTextFormat(_loc4_,14,"center");
         _loc4_.text = param1;
         _loc4_.autoSize = TextFieldAutoSize.NONE;
         _loc4_.multiline = false;
         _loc4_.wordWrap = false;
         _loc4_.width = _loc4_.textWidth < 40 ? 40 : _loc4_.textWidth + 5;
         _loc4_.height = _loc4_.textHeight + 5;
         _loc4_.x = 7;
         _loc4_.y = -73;
         _loc3_.x = param2.x;
         _loc3_.y = param2.y;
         _loc3_.addChild(_loc4_);
         addChild(_loc3_);
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 20;
         var _loc8_:int = 40;
         var _loc9_:Number = _loc4_.height;
         var _loc10_:Number = _loc4_.width;
         var _loc11_:Shape = new Shape();
         _loc11_.graphics.beginFill(16777215);
         _loc11_.graphics.lineStyle(2);
         _loc11_.graphics.moveTo(_loc5_ + _loc7_ * 0.5,_loc6_);
         _loc11_.graphics.lineTo(_loc5_ + _loc7_,_loc6_ - _loc8_);
         _loc11_.graphics.curveTo(_loc5_,_loc6_ - _loc8_,_loc5_,_loc6_ - _loc7_ - _loc8_);
         _loc11_.graphics.lineTo(_loc5_,_loc6_ - _loc8_ - _loc9_);
         _loc11_.graphics.curveTo(_loc5_,_loc6_ - _loc8_ - _loc7_ - _loc9_,_loc5_ + _loc7_,_loc6_ - _loc7_ - _loc8_ - _loc9_);
         _loc11_.graphics.lineTo(_loc5_ + _loc10_,_loc6_ - _loc7_ - _loc8_ - _loc9_);
         _loc11_.graphics.curveTo(_loc5_ + _loc10_ + _loc7_,_loc6_ - _loc7_ - _loc8_ - _loc9_,_loc5_ + _loc10_ + _loc7_,_loc6_ - _loc8_ - _loc9_);
         _loc11_.graphics.lineTo(_loc5_ + _loc10_ + _loc7_,_loc6_ - _loc7_ - _loc8_);
         _loc11_.graphics.curveTo(_loc5_ + _loc10_ + _loc7_,_loc6_ - _loc8_,_loc5_ + _loc10_,_loc6_ - _loc8_);
         _loc11_.graphics.lineTo(_loc5_ + _loc7_ + _loc7_,_loc6_ - _loc8_);
         _loc11_.graphics.lineTo(_loc5_ + _loc7_ * 0.5,_loc6_);
         _loc11_.graphics.endFill();
         var _loc12_:BitmapFilter = new DropShadowFilter(5,60,0,1,16,16,0.9,3,false,false,false);
         var _loc13_:Array = new Array();
         _loc13_.push(_loc12_);
         filters = _loc13_;
         _loc3_.addChildAt(_loc11_,0);
         bubbleAlign(_loc3_,_loc4_);
         setTimeout(removeChild,3000,_loc3_);
      }
      
      private function highlightLine(param1:String) : void
      {
         var _loc2_:* = undefined;
         if(param1 == "0")
         {
            return;
         }
         for(_loc2_ in currentWindow.linesArr)
         {
            currentWindow.linesArr[_loc2_].background = false;
         }
         currentWindow.linesArr[param1].background = true;
      }
      
      public function init(param1:XML, param2:CCommunicatorAS3, param3:Object) : void
      {
         Comm = param2;
         chatData = param1;
         oMainCrd.x = param3.mainCrdX;
         oMainCrd.y = param3.mainCrdY;
         oUserCrd.x = param3.userCrdX;
         oUserCrd.y = param3.userCrdY;
         oOppCrd.x = param3.oppCrdX;
         oOppCrd.y = param3.oppCrdY;
         addEventListener(GameEvent.CHAT_MESSAGE_RECIEVE,onShowOpponentBubble);
         categoryArr = chatData.children();
         addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
      }
      
      private function bubbleAlign(param1:MovieClip, param2:TextField) : void
      {
         if(param1.x + param1.width > 798)
         {
            param1.getChildAt(0).scaleX = -1;
            param2.x -= param1.width / 2;
         }
         if(param1.y - param1.height < 2)
         {
            param1.getChildAt(0).scaleY = -1;
            param2.y = 50;
         }
      }
      
      private function addListeners() : void
      {
         stage.addEventListener(KeyboardEvent.KEY_UP,onKeyUp);
      }
      
      public function onShowOpponentBubble(param1:GameEvent) : void
      {
         showBubble(param1.obj.str,oOppCrd);
      }
      
      private function setDefTextFormat(param1:TextField, param2:int = 12, param3:String = "left") : void
      {
         var _loc4_:CDefFont = new CDefFont();
         var _loc5_:TextFormat = new TextFormat();
         _loc5_.bold = true;
         _loc5_.font = _loc4_.fontName;
         _loc5_.size = param2;
         _loc5_.leading = -1;
         _loc5_.align = param3;
         param1.backgroundColor = 39167;
         param1.selectable = false;
         param1.condenseWhite = false;
         param1.wordWrap = true;
         param1.multiline = true;
         param1.defaultTextFormat = _loc5_;
         param1.embedFonts = true;
         param1.antiAliasType = AntiAliasType.ADVANCED;
         param1.autoSize = TextFieldAutoSize.LEFT;
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         buildWindow(currentMessNum);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:int = param1.charCode - 48;
         if(_loc2_ < 0 || _loc2_ >= currentWindow.linesArr.length)
         {
            return;
         }
         if(_loc2_ == 0 && currentMessNum == 0)
         {
            return;
         }
         removeListeners();
         if(currentMessNum > 0)
         {
            setTimeout(buildWindow,1000,0);
            highlightLine(_loc2_.toString());
            if(_loc2_ != 0)
            {
               showBubble(currentWindow.linesArr[_loc2_].text,oUserCrd);
            }
            return;
         }
         buildWindow(_loc2_);
      }
      
      private function removeListeners() : void
      {
         stage.removeEventListener(KeyboardEvent.KEY_UP,onKeyUp);
      }
      
      private function buildWindow(param1:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:XMLList = null;
         var _loc5_:int = 0;
         var _loc6_:TextField = null;
         if(param1 > categoryArr.length() && param1 > 0)
         {
            return;
         }
         addListeners();
         if(currentWindow)
         {
            removeChild(currentWindow);
         }
         currentMessNum = param1;
         currentWindow = new CMenuAS3();
         var _loc2_:Number = 0;
         if(param1 == 0)
         {
            _loc3_ = 130;
            _loc4_ = categoryArr;
         }
         else
         {
            _loc3_ = 160;
            _loc4_ = categoryArr[param1 - 1].children();
            if(lastMessNum == 0)
            {
               lastMessNum = param1;
            }
         }
         while(_loc5_ < _loc4_.length())
         {
            _loc6_ = new TextField();
            setDefTextFormat(_loc6_);
            _loc6_.htmlText = "<font color=\'#FFFFFF\'>" + _loc4_[_loc5_].@key + ": </font><font >" + _loc4_[_loc5_].@txt.toUpperCase() + "</font>";
            _loc6_.width = _loc3_ - 10;
            _loc6_.y = currentWindow.bg_mc.center_mc.y + _loc2_;
            _loc6_.x += 5;
            currentWindow.linesArr[_loc4_[_loc5_].@key] = _loc6_;
            currentWindow.addChild(_loc6_);
            _loc2_ += _loc6_.height;
            _loc5_++;
         }
         currentWindow.bg_mc.center_mc.width = _loc3_;
         currentWindow.bg_mc.bot_mc.width = _loc3_;
         currentWindow.bg_mc.top_mc.width = _loc3_;
         currentWindow.botLine_mc.width = _loc3_;
         currentWindow.topLine_mc.width = _loc3_;
         currentWindow.bg_mc.center_mc.height = _loc2_ + 3;
         currentWindow.bg_mc.bot_mc.y = currentWindow.bg_mc.center_mc.y + currentWindow.bg_mc.center_mc.height;
         currentWindow.botLine_mc.y = currentWindow.bg_mc.center_mc.y + currentWindow.bg_mc.center_mc.height;
         currentWindow.x = oMainCrd.x;
         currentWindow.y = oMainCrd.y;
         addChild(currentWindow);
         if(param1 == 0)
         {
            highlightLine(lastMessNum.toString());
            lastMessNum = 0;
         }
      }
   }
}

