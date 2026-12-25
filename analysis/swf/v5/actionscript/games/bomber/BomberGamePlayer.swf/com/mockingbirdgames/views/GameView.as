package com.mockingbirdgames.views
{
   import flash.display.Sprite;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.DropShadowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   
   public class GameView extends Sprite
   {
      
      public static var hudFont:String = "gameTitle";
      
      public static var hudSize:int = 18;
      
      public static var hudColor:uint = 16763955;
      
      public static var hudBold:Boolean = true;
      
      public static var messageFont:String = "gameTitle";
      
      private static const MESSAGE_MAX_FONT_SIZE:int = 300;
      
      private static const MESSAGE_MIN_FONT_SIZE:int = 8;
      
      private static const MESSAGE_FONT_SIZE_INCREMENT:int = 4;
      
      private var _showHud:Boolean = true;
      
      public var livesText:TextField;
      
      private var _timeToDisplay:int = 0;
      
      private var _showWinLose:Boolean = false;
      
      private var _backgroundColor:uint = 0;
      
      public var timeText:TextField;
      
      private var _numLivesToDisplay:int = 0;
      
      private var messageText:TextField;
      
      private var _targetScore:int = 0;
      
      private var _showMessages:Boolean = true;
      
      private var messageOverlay:Sprite;
      
      private var _winLoseMessage:String = "";
      
      public var scoreText:TextField;
      
      private var _showTitle:Boolean = false;
      
      private var _titleMessage:String = "";
      
      private var _scoreToDisplay:int = 0;
      
      private var hud:Sprite;
      
      private var _showPause:Boolean = false;
      
      public function GameView()
      {
         super();
         name = "gameView";
         hud = new Sprite();
         addChild(hud);
         livesText = new TextField();
         livesText.embedFonts = true;
         livesText.defaultTextFormat = new TextFormat(hudFont,hudSize,hudColor,hudBold,null,null,null,null,TextFormatAlign.LEFT);
         livesText.autoSize = TextFieldAutoSize.LEFT;
         livesText.filters = [new DropShadowFilter(1,45,0,1,0,0,1,BitmapFilterQuality.HIGH)];
         hud.addChild(livesText);
         scoreText = new TextField();
         scoreText.embedFonts = true;
         scoreText.defaultTextFormat = new TextFormat(hudFont,hudSize,hudColor,hudBold,null,null,null,null,TextFormatAlign.CENTER);
         scoreText.autoSize = TextFieldAutoSize.CENTER;
         scoreText.filters = [new DropShadowFilter(1,45,0,1,0,0,1,BitmapFilterQuality.HIGH)];
         hud.addChild(scoreText);
         timeText = new TextField();
         timeText.embedFonts = true;
         timeText.defaultTextFormat = new TextFormat(hudFont,hudSize,hudColor,hudBold,null,null,null,null,TextFormatAlign.RIGHT);
         timeText.autoSize = TextFieldAutoSize.RIGHT;
         timeText.filters = [new DropShadowFilter(1,45,0,1,0,0,1,BitmapFilterQuality.HIGH)];
         hud.addChild(timeText);
         messageOverlay = new Sprite();
         messageOverlay.visible = false;
         addChild(messageOverlay);
         messageText = new TextField();
         messageText.embedFonts = true;
         messageText.defaultTextFormat = new TextFormat(messageFont,null,null,null,null,null,null,null,TextFormatAlign.CENTER);
         messageText.autoSize = TextFieldAutoSize.CENTER;
         messageText.wordWrap = true;
         messageText.filters = [new DropShadowFilter(4,45,0,0.5,8,8,1,BitmapFilterQuality.HIGH)];
         messageOverlay.addChild(messageText);
      }
      
      public function get targetScore() : int
      {
         return _targetScore;
      }
      
      public function set targetScore(param1:int) : void
      {
         if(param1 != _targetScore)
         {
            _targetScore = param1;
            updateScoreDisplay();
         }
      }
      
      public function get timeToDisplay() : int
      {
         return _timeToDisplay;
      }
      
      override public function set width(param1:Number) : void
      {
         resizeGameWindow(param1,height);
         super.width = param1;
      }
      
      public function get titleMessage() : String
      {
         return _titleMessage;
      }
      
      private function drawBackground(param1:Number, param2:Number, param3:uint) : void
      {
         graphics.clear();
         graphics.beginFill(param3);
         graphics.drawRect(0,0,param1,param2);
         graphics.endFill();
      }
      
      private function resizeMessageOverlay() : void
      {
         messageOverlay.graphics.clear();
         messageOverlay.graphics.beginFill(0,0.5);
         messageOverlay.graphics.drawRect(0,0,unscaledWidth,unscaledHeight);
         messageOverlay.graphics.endFill();
         messageText.width = unscaledWidth;
      }
      
      public function set titleMessage(param1:String) : void
      {
         if(param1 != _titleMessage)
         {
            _titleMessage = param1;
            updateTitleDisplay();
         }
      }
      
      public function set timeToDisplay(param1:int) : void
      {
         if(param1 != _timeToDisplay)
         {
            _timeToDisplay = param1;
            updateTimeDisplay();
         }
      }
      
      private function resizeHud() : void
      {
         livesText.x = 10;
         livesText.y = 5;
         scoreText.x = unscaledWidth / 2;
         scoreText.y = 5;
         timeText.x = unscaledWidth - 15;
         timeText.y = 5;
      }
      
      private function updateLivesDisplay() : void
      {
         if(numLivesToDisplay > -1)
         {
            livesText.text = numLivesToDisplay.toString();
            livesText.visible = true;
         }
         else
         {
            livesText.text = "";
            livesText.visible = false;
         }
      }
      
      public function get numLivesToDisplay() : int
      {
         return _numLivesToDisplay;
      }
      
      public function set showWinLose(param1:Boolean) : void
      {
         if(param1 != _showWinLose)
         {
            _showWinLose = param1;
            updateWinLoseDisplay();
         }
      }
      
      private function updateWinLoseDisplay() : void
      {
         updateMessageDisplay(winLoseMessage,showWinLose,65280);
      }
      
      public function set backgroundColor(param1:uint) : void
      {
         if(param1 != _backgroundColor)
         {
            _backgroundColor = param1;
            drawBackground(width,height,_backgroundColor);
         }
      }
      
      public function set showTitle(param1:Boolean) : void
      {
         if(param1 != _showTitle)
         {
            _showTitle = param1;
            updateTitleDisplay();
         }
      }
      
      public function set scoreToDisplay(param1:int) : void
      {
         if(param1 != _scoreToDisplay)
         {
            _scoreToDisplay = param1;
            updateScoreDisplay();
         }
      }
      
      public function get showHud() : Boolean
      {
         return _showHud;
      }
      
      private function updateTimeDisplay() : void
      {
         if(timeToDisplay > -1)
         {
            timeText.text = formatMinutesSeconds(timeToDisplay);
            timeText.visible = true;
         }
         else
         {
            timeText.text = "";
            timeText.visible = false;
         }
      }
      
      public function get winLoseMessage() : String
      {
         return _winLoseMessage;
      }
      
      private function get unscaledHeight() : Number
      {
         return height / scaleY;
      }
      
      private function updateTitleDisplay() : void
      {
         updateMessageDisplay(titleMessage,showTitle,16777215);
      }
      
      public function set numLivesToDisplay(param1:int) : void
      {
         if(param1 != _numLivesToDisplay)
         {
            _numLivesToDisplay = param1;
            updateLivesDisplay();
         }
      }
      
      private function updateScoreDisplay() : void
      {
         if(scoreToDisplay > -1)
         {
            scoreText.text = scoreToDisplay.toString();
            if(targetScore > 0)
            {
               scoreText.appendText(" of " + targetScore);
            }
            scoreText.visible = true;
         }
         else
         {
            scoreText.text = "";
            scoreText.visible = false;
         }
      }
      
      public function set showMessages(param1:Boolean) : void
      {
         if(param1 != _showMessages)
         {
            _showMessages = param1;
            updateWinLoseDisplay();
            updateTitleDisplay();
            updatePauseDisplay();
         }
      }
      
      private function get unscaledWidth() : Number
      {
         return width / scaleX;
      }
      
      public function get showWinLose() : Boolean
      {
         return _showWinLose;
      }
      
      private function resizeGameWindow(param1:Number, param2:Number) : void
      {
         drawBackground(param1,param2,backgroundColor);
         scrollRect = new Rectangle(0,0,param1,param2);
         resizeHud();
         resizeMessageOverlay();
      }
      
      public function get showTitle() : Boolean
      {
         return _showTitle;
      }
      
      public function get backgroundColor() : uint
      {
         return _backgroundColor;
      }
      
      override public function set height(param1:Number) : void
      {
         resizeGameWindow(width,param1);
         super.height = param1;
      }
      
      public function get scoreToDisplay() : int
      {
         return _scoreToDisplay;
      }
      
      public function get showMessages() : Boolean
      {
         return _showMessages;
      }
      
      public function set winLoseMessage(param1:String) : void
      {
         if(param1 != _winLoseMessage)
         {
            _winLoseMessage = param1;
            updateWinLoseDisplay();
         }
      }
      
      private function updatePauseDisplay() : void
      {
         updateMessageDisplay("PAUSED",showPause,16711680,0.4);
      }
      
      public function set showPause(param1:Boolean) : void
      {
         if(param1 != _showPause)
         {
            _showPause = param1;
            updatePauseDisplay();
         }
      }
      
      private function updateMessageDisplay(param1:String = "", param2:Boolean = true, param3:uint = 16777215, param4:Number = 1) : void
      {
         var _loc5_:TextFormat = null;
         var _loc6_:int = 0;
         if(param2 && showMessages)
         {
            messageText.text = param1;
            _loc5_ = new TextFormat();
            _loc6_ = MESSAGE_MAX_FONT_SIZE;
            while(_loc6_ >= MESSAGE_MIN_FONT_SIZE)
            {
               _loc5_.size = _loc6_;
               messageText.setTextFormat(_loc5_);
               if(messageText.height < unscaledHeight)
               {
                  break;
               }
               _loc6_ -= MESSAGE_FONT_SIZE_INCREMENT;
            }
            messageText.y = (unscaledHeight - messageText.height) / 2;
            _loc5_ = new TextFormat(null,null,param3);
            messageText.setTextFormat(_loc5_);
            messageText.alpha = param4;
            messageOverlay.visible = true;
         }
         else
         {
            messageOverlay.visible = false;
         }
      }
      
      public function get showPause() : Boolean
      {
         return _showPause;
      }
      
      public function set showHud(param1:Boolean) : void
      {
         if(param1 != _showHud)
         {
            _showHud = param1;
            hud.visible = _showHud;
         }
      }
      
      private function formatMinutesSeconds(param1:int) : String
      {
         var _loc2_:int = param1 / 60;
         var _loc3_:int = param1 % 60;
         var _loc4_:String = _loc2_ > 0 ? _loc2_.toString() : "0";
         _loc4_ = _loc4_ + ":";
         return _loc4_ + (_loc3_ > 9 ? _loc3_.toString() : "0" + _loc3_.toString());
      }
   }
}

