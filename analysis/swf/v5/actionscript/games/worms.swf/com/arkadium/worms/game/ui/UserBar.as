package com.arkadium.worms.game.ui
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.ProjectEvent;
   import external.caurina.transitions.Tweener;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class UserBar extends Sprite
   {
      
      public var _tfScore:TextField;
      
      public var _smcLifeIndicator:MovieClip;
      
      private var _sName:String;
      
      public var _mcHealthBar:Sprite;
      
      private var _nScore:Number;
      
      private var _nHealth:Number;
      
      private var _nTimeChange:Number = 1;
      
      private var _nMaxHealth:Number = 100;
      
      public var _tfName:TextField;
      
      public function UserBar()
      {
         super();
         _tfName.text = "name";
         score = 0;
         _mcHealthBar.x = 406;
         var _loc1_:int = 0;
         while(_loc1_ < 3)
         {
            _smcLifeIndicator["_smcLife" + _loc1_].gotoAndStop(1);
            _loc1_++;
         }
      }
      
      public function set maxHealth(param1:Number) : void
      {
         _nMaxHealth = param1;
         _nHealth = param1;
         Tweener.addTween(_mcHealthBar,{
            "x":230,
            "time":_nTimeChange,
            "transition":"linear"
         });
      }
      
      public function get score() : Number
      {
         return _nScore;
      }
      
      public function get health() : Number
      {
         return _nHealth;
      }
      
      public function get maxHealth() : Number
      {
         return _nMaxHealth;
      }
      
      public function set login(param1:String) : void
      {
         _sName = param1;
         _tfName.text = _sName;
      }
      
      public function set score(param1:Number) : void
      {
         _nScore = param1;
         _tfScore.text = String(_nScore);
      }
      
      public function set health(param1:Number) : void
      {
         _nHealth = isNaN(param1) ? 0 : Math.min(Math.max(0,param1),_nMaxHealth);
         if(_nHealth <= 0)
         {
            EventManager.getInstance().dispatchEvent(new ProjectEvent("START_NEW_LEVEL"));
         }
         if(_nMaxHealth == 0)
         {
            return;
         }
         var _loc2_:Number = _nHealth / _nMaxHealth;
         var _loc3_:Number = 176 * (1 - _loc2_);
         Tweener.addTween(_mcHealthBar,{
            "x":230 + _loc3_,
            "time":_nTimeChange,
            "transition":"easeoutquad"
         });
      }
   }
}

