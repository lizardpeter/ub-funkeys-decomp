class Daikiri.Game.SoundManager
{
   var aimingrapido;
   var beep;
   var blade;
   var carToCarHeavy;
   var carToCarLight;
   var carToObstHeavy;
   var carToObstLight;
   var crash;
   var engineHigh;
   var engineIdle;
   var engineMed;
   var finish;
   var hook;
   var jack;
   var lap;
   var revToHigh;
   var revToMed;
   var sem1;
   var sem2;
   var shift;
   var skidding;
   var soundsOn;
   static var instance;
   var skiddingStopped = true;
   function SoundManager()
   {
   }
   static function GetInstance()
   {
      if(instance == null)
      {
         instance = new Daikiri.Game.SoundManager();
      }
      return instance;
   }
   function Initialize(mc, soundsOn)
   {
      this.soundsOn = soundsOn;
      this.beep = new Sound(mc.createEmptyMovieClip("beep",mc.getNextHighestDepth()));
      this.beep.attachSound("beep");
      this.aimingrapido = new Sound(mc.createEmptyMovieClip("aiming-rapido",mc.getNextHighestDepth()));
      this.aimingrapido.attachSound("aiming-rapido");
      this.sem1 = new Sound(mc.createEmptyMovieClip("sem1",mc.getNextHighestDepth()));
      this.sem1.attachSound("sem1");
      this.sem2 = new Sound(mc.createEmptyMovieClip("sem2",mc.getNextHighestDepth()));
      this.sem2.attachSound("sem2");
      GetInstance().PlaySound("splashLoop",0,9999);
      this.skidding = new Sound(mc.createEmptyMovieClip("skidding",mc.getNextHighestDepth()));
      this.skidding.attachSound("skidding");
      this.skidding.onSoundComplete = function()
      {
         GetInstance().skiddingStopped = true;
      };
      this.crash = new Sound(mc.createEmptyMovieClip("crash",mc.getNextHighestDepth()));
      this.crash.attachSound("crash");
      this.lap = new Sound(mc.createEmptyMovieClip("lap",mc.getNextHighestDepth()));
      this.lap.attachSound("lap");
      this.finish = new Sound(mc.createEmptyMovieClip("finish",mc.getNextHighestDepth()));
      this.finish.attachSound("finish");
      this.carToCarHeavy = new Sound(mc.createEmptyMovieClip("carToCarHeavy",mc.getNextHighestDepth()));
      this.carToCarHeavy.attachSound("carToCarHeavy");
      this.carToCarLight = new Sound(mc.createEmptyMovieClip("carToCarLight",mc.getNextHighestDepth()));
      this.carToCarLight.attachSound("carToCarLight");
      this.carToObstHeavy = new Sound(mc.createEmptyMovieClip("carToObstHeavy",mc.getNextHighestDepth()));
      this.carToObstHeavy.attachSound("carToObstHeavy");
      this.carToObstLight = new Sound(mc.createEmptyMovieClip("carToObstLight",mc.getNextHighestDepth()));
      this.carToObstLight.attachSound("carToObstLight");
      this.engineHigh = new Sound(mc.createEmptyMovieClip("engineHigh",mc.getNextHighestDepth()));
      this.engineHigh.attachSound("engineHigh");
      this.engineIdle = new Sound(mc.createEmptyMovieClip("engineIdle",mc.getNextHighestDepth()));
      this.engineIdle.attachSound("engineIdle");
      this.engineMed = new Sound(mc.createEmptyMovieClip("engineMed",mc.getNextHighestDepth()));
      this.engineMed.attachSound("engineMed");
      this.revToHigh = new Sound(mc.createEmptyMovieClip("revToHigh",mc.getNextHighestDepth()));
      this.revToHigh.attachSound("revToHigh");
      this.revToMed = new Sound(mc.createEmptyMovieClip("revToMed",mc.getNextHighestDepth()));
      this.revToMed.attachSound("revToMed");
      this.shift = new Sound(mc.createEmptyMovieClip("shift",mc.getNextHighestDepth()));
      this.shift.attachSound("shift");
      this.jack = new Sound(mc.createEmptyMovieClip("jack",mc.getNextHighestDepth()));
      this.jack.attachSound("jack");
      this.hook = new Sound(mc.createEmptyMovieClip("hook",mc.getNextHighestDepth()));
      this.hook.attachSound("hook");
      this.blade = new Sound(mc.createEmptyMovieClip("blade",mc.getNextHighestDepth()));
      this.blade.attachSound("blade");
   }
   function set SoundsOn(playSounds)
   {
      this.soundsOn = playSounds;
   }
   function PlaySound(soundName, millOffset, repeat, vol)
   {
      if(!this.soundsOn)
      {
         return undefined;
      }
      if(vol == undefined)
      {
         vol = 100;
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
         case "finish":
            this.finish.start(millOffset,repeat);
            break;
         case "lap":
            this.lap.start(millOffset,repeat);
            break;
         case "crash":
            this.crash.start(millOffset,repeat);
            break;
         case "skidding":
            if(this.skiddingStopped)
            {
               this.skiddingStopped = false;
               this.skidding.start(millOffset,repeat);
            }
            break;
         case "carToCarHeavy":
            this.carToCarHeavy.start(millOffset,repeat);
            this.carToCarHeavy.setVolume(vol);
            break;
         case "carToCarLight":
            this.carToCarLight.start(millOffset,repeat);
            this.carToCarLight.setVolume(vol);
            break;
         case "carToObstHeavy":
            this.carToObstHeavy.start(millOffset,repeat);
            this.carToObstHeavy.setVolume(vol);
            break;
         case "carToCarLight":
            this.carToCarLight.start(millOffset,repeat);
            this.carToCarLight.setVolume(vol);
            break;
         case "engineHigh":
            this.engineHigh.start(millOffset,repeat);
            this.engineHigh.setVolume(vol);
            break;
         case "revToHigh":
            this.revToHigh.start(millOffset,repeat);
            this.revToHigh.setVolume(vol);
            break;
         case "engineIdle":
            this.engineIdle.start(millOffset,repeat);
            this.engineIdle.setVolume(vol);
            break;
         case "revToMed":
            this.revToMed.start(millOffset,repeat);
            this.revToMed.setVolume(vol);
            break;
         case "engineMed":
            this.engineMed.start(millOffset,repeat);
            this.engineMed.setVolume(vol);
            break;
         case "shift":
            this.shift.start(millOffset,repeat);
            this.shift.setVolume(vol);
            break;
         case "jack":
            this.jack.start(millOffset,repeat);
            this.jack.setVolume(vol);
            break;
         case "hook":
            this.hook.start(millOffset,repeat);
            this.hook.setVolume(vol);
            break;
         case "blade":
            this.blade.start(millOffset,repeat);
            this.blade.setVolume(vol);
         default:
            return;
      }
   }
   function StopSound(soundName)
   {
      if(soundName === "skidding")
      {
         if(!this.skiddingStopped)
         {
            this.skidding.stop();
            this.skiddingStopped = true;
         }
      }
   }
}
