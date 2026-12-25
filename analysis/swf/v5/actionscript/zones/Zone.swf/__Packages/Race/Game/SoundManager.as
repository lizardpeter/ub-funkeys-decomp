class Race.Game.SoundManager
{
   var aimingrapido;
   var beep;
   var crash;
   var finish;
   var gameLoop;
   var gameState;
   var lap;
   var mainLoop;
   var mainStart;
   var sem1;
   var sem2;
   var skidding;
   var soundsOn;
   var splashLoop;
   var splashStart;
   static var instance;
   var skiddingStopped = true;
   function SoundManager()
   {
   }
   static function GetInstance()
   {
      if(instance == null)
      {
         instance = new Race.Game.SoundManager();
      }
      return instance;
   }
   function Initialize(mc, soundsOn)
   {
      this.soundsOn = soundsOn;
   }
   function set SoundsOn(playSounds)
   {
      this.soundsOn = playSounds;
      if(!this.soundsOn)
      {
         stopAllSounds();
      }
      else
      {
         switch(this.gameState)
         {
            case "splash":
               this.splashStart.start(0,1);
               break;
            case "menu":
               this.mainStart.start(0,1);
               break;
            case "game":
               this.gameLoop.start(0,1);
         }
      }
   }
   function PlaySound(soundName, millOffset, repeat)
   {
      if(!this.soundsOn)
      {
         return undefined;
      }
      switch(soundName)
      {
         case "beep":
            this.beep.start(millOffset,repeat);
            break;
         case "aiming-rapido":
            this.aimingrapido.start(millOffset,repeat);
            break;
         case "Sem1":
            this.sem1.start(millOffset,repeat);
            break;
         case "Sem2":
            this.sem2.start(millOffset,repeat);
            break;
         case "main":
            this.gameState = "menu";
            this.mainStart.start(millOffset,repeat);
            break;
         case "finish":
            this.finish.start(millOffset,repeat);
            break;
         case "lap":
            this.lap.start(millOffset,repeat);
            break;
         case "mainLoop":
            this.mainLoop.start(millOffset,repeat);
            break;
         case "crash":
            this.crash.start(millOffset,repeat);
            break;
         case "splash":
            this.gameState = "splash";
            this.gameLoop.stop();
            this.mainStart.stop();
            this.mainLoop.stop();
            this.splashStart.start(millOffset,repeat);
            break;
         case "splashLoop":
            this.splashLoop.start(millOffset,repeat);
            break;
         case "gameLoop":
            this.gameState = "game";
            this.mainStart.stop();
            this.mainLoop.stop();
            this.splashStart.stop();
            this.splashLoop.stop();
            this.gameLoop.start(millOffset,repeat);
            break;
         case "skidding":
            if(this.skiddingStopped)
            {
               this.skiddingStopped = false;
               this.skidding.start(millOffset,repeat);
            }
         default:
            return;
      }
   }
   function StopSound(soundName)
   {
      var _loc0_;
      if((_loc0_ = soundName) === "skidding")
      {
         if(!this.skiddingStopped)
         {
            this.skidding.stop();
            this.skiddingStopped = true;
         }
      }
   }
}
