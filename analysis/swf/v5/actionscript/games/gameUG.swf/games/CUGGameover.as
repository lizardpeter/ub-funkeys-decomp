package games
{
   import flash.display.*;
   import flash.events.*;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol68")]
   public class CUGGameover extends MovieClip
   {
      
      public var _stfPleaseRank:TextField;
      
      private var _numRating:int;
      
      public var _smcRating:MovieClip;
      
      public var _stfCoins:TextField;
      
      public var _sbtLeave:SimpleButton;
      
      public var _stfHeader:TextField;
      
      public var _stfStars:TextField;
      
      public var _stfGameName:TextField;
      
      public var _sbtPlayAgain:SimpleButton;
      
      private var _numCoins:Number;
      
      public var _stfUserName:TextField;
      
      public function CUGGameover(param1:String, param2:String, param3:Number, param4:Number)
      {
         super();
         this._stfHeader.text = "YOU HAVE BEEN PLAYING";
         this._stfGameName.text = param1;
         this._stfUserName.text = "BY: " + param2;
         this._stfStars.text = param3.toString();
         this._stfCoins.text = param4.toString();
         this._stfPleaseRank.text = "PLEASE RANK THIS GAME";
         this._sbtLeave.visible = false;
         this._sbtPlayAgain.visible = false;
         this._numCoins = param4;
         this.manageCircles();
      }
      
      private function onCircleOver(param1:MouseEvent) : void
      {
         var _loc5_:MovieClip = null;
         var _loc2_:MovieClip = param1.target as MovieClip;
         _loc2_.getChildAt(2).visible = true;
         var _loc3_:Number = Number(_loc2_.name.substr(5,1));
         var _loc4_:int = 1;
         while(_loc4_ <= _loc3_)
         {
            _loc5_ = this._smcRating["_smcR" + _loc4_];
            _loc5_.getChildAt(1).visible = true;
            _loc4_++;
         }
      }
      
      private function onAgainClick(param1:MouseEvent) : void
      {
         dispatchEvent(new GameEvent(GameEvent.UG_AGAIN));
         this._sbtLeave.removeEventListener(MouseEvent.CLICK,this.onLeaveClick);
         this._sbtPlayAgain.removeEventListener(MouseEvent.CLICK,this.onAgainClick);
      }
      
      private function onLeaveClick(param1:MouseEvent) : void
      {
         dispatchEvent(new GameEvent(GameEvent.UG_OVER,{
            "rating":this._numRating,
            "coins":this._numCoins
         }));
         this._sbtLeave.removeEventListener(MouseEvent.CLICK,this.onLeaveClick);
         this._sbtPlayAgain.removeEventListener(MouseEvent.CLICK,this.onAgainClick);
      }
      
      private function onCircleOut(param1:MouseEvent) : void
      {
         var _loc5_:MovieClip = null;
         var _loc2_:MovieClip = param1.target as MovieClip;
         _loc2_.getChildAt(2).visible = false;
         var _loc3_:Number = Number(_loc2_.name.substr(5,1));
         var _loc4_:int = 1;
         while(_loc4_ <= _loc3_)
         {
            _loc5_ = this._smcRating["_smcR" + _loc4_];
            _loc5_.getChildAt(1).visible = false;
            _loc4_++;
         }
      }
      
      private function onCircleClick(param1:MouseEvent) : void
      {
         var _loc4_:MovieClip = null;
         var _loc2_:MovieClip = param1.target.parent as MovieClip;
         _loc2_.getChildAt(2).visible = false;
         this._numRating = Number(_loc2_.name.substr(5,1));
         this._stfPleaseRank.visible = false;
         this._sbtLeave.visible = true;
         this._sbtPlayAgain.visible = true;
         this._sbtLeave.addEventListener(MouseEvent.CLICK,this.onLeaveClick);
         this._sbtPlayAgain.addEventListener(MouseEvent.CLICK,this.onAgainClick);
         var _loc3_:int = 1;
         while(_loc3_ <= 5)
         {
            _loc4_ = this._smcRating["_smcR" + _loc3_];
            _loc4_.removeEventListener(MouseEvent.ROLL_OVER,this.onCircleOver);
            _loc4_.removeEventListener(MouseEvent.ROLL_OUT,this.onCircleOut);
            _loc4_.removeEventListener(MouseEvent.CLICK,this.onCircleClick);
            _loc3_++;
         }
      }
      
      private function manageCircles() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 1;
         while(_loc1_ <= 5)
         {
            _loc2_ = this._smcRating["_smcR" + _loc1_];
            _loc2_.getChildAt(1).visible = false;
            _loc2_.getChildAt(2).visible = false;
            _loc2_.addEventListener(MouseEvent.ROLL_OVER,this.onCircleOver);
            _loc2_.addEventListener(MouseEvent.ROLL_OUT,this.onCircleOut);
            _loc2_.addEventListener(MouseEvent.CLICK,this.onCircleClick);
            _loc1_++;
         }
      }
   }
}

