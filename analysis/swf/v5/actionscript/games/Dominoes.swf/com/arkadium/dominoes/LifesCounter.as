package com.arkadium.dominoes
{
   public class LifesCounter
   {
      
      private static const _TOTAL_LIFES:int = 3;
      
      private var _opplifes:mcLifes;
      
      private var _mylifes:mcLifes;
      
      public function LifesCounter($mylifes:mcLifes, $oppLievs:mcLifes)
      {
         super();
         this._mylifes = $mylifes;
         this._opplifes = $oppLievs;
         this.reset();
      }
      
      private function oppLoseLife() : void
      {
         this._opplifes.prevFrame();
      }
      
      private function iAmLoseLife() : void
      {
         this._mylifes.prevFrame();
      }
      
      public function get isDied() : Boolean
      {
         if(this._mylifes.currentFrame == 1 || this._opplifes.currentFrame == 1)
         {
            return true;
         }
         return false;
      }
      
      private function reset() : void
      {
         this._mylifes.gotoAndStop(_TOTAL_LIFES + 1);
         this._opplifes.gotoAndStop(_TOTAL_LIFES + 1);
      }
      
      public function loseLife($isUser:Boolean) : void
      {
         if($isUser)
         {
            this.iAmLoseLife();
         }
         else
         {
            this.oppLoseLife();
         }
      }
      
      public function resetOppLifes() : void
      {
         this._opplifes.gotoAndStop(_TOTAL_LIFES + 1);
      }
      
      public function resetMyLifes() : void
      {
         this._mylifes.gotoAndStop(_TOTAL_LIFES + 1);
      }
   }
}

