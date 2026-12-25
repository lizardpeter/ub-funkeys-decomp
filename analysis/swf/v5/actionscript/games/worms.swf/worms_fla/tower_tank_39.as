package worms_fla
{
   import com.arkadium.worms.game.player.body.PlayerBody;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol215")]
   public dynamic class tower_tank_39 extends MovieClip
   {
      
      public var _cBody:PlayerBody;
      
      public var _smcGun:MovieClip;
      
      public function tower_tank_39()
      {
         super();
         addFrameScript(5,frame6,16,frame17);
      }
      
      internal function frame17() : *
      {
         stop();
      }
      
      internal function frame6() : *
      {
         stop();
      }
   }
}

