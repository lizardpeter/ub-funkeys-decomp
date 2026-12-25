class Snd
{
   static var SND_ARRAY = new Array();
   function Snd()
   {
      Snd.splashSound = new Sound(_root.mcBg);
      Snd.flySound = new Sound(_root.mcBg);
      Snd.blaster1 = new Sound(_root.mcBg);
      Snd.funkeyPicked = new Sound(_root.mcBg);
      Snd.blaster2 = new Sound(_root.mcBg);
      Snd.burnLight = new Sound(_root.mcBg);
      Snd.helicopterDie = new Sound(_root.newRound);
      Snd.score = new Sound(_root.mcBg);
      Snd.helicopterLoop = new Sound(_root.mcBg);
      Snd.laserBeam = new Sound(_root.mcBg);
      Snd.funkeyDrop = new Sound(_root.mcBg);
      Snd.cage_hit_ground = new Sound(_root.mcBg);
      Snd.cage_lower = new Sound(_root.mcBg);
      Snd.lose_funky_lightning = new Sound(_root.mcBg);
      Snd.cage_full = new Sound(_root.mcBg);
      Snd.gameOver = new Sound(_root.newRound);
      Snd.levelComplete = new Sound(_root.newRound);
      Snd.SND_ARRAY = [Snd.blaster1, Snd.burnLight, Snd.score, Snd.laserBeam, Snd.funkeyDrop];
      Snd.blaster1.attachSound("blaster1");
      Snd.funkeyPicked.attachSound("funkeyPicked");
      Snd.burnLight.attachSound("burnLight");
      Snd.helicopterDie.attachSound("helicopterDie");
      Snd.score.attachSound("score");
      Snd.helicopterLoop.attachSound("helicopterLoop");
      Snd.laserBeam.attachSound("laserBeam");
      Snd.funkeyDrop.attachSound("funkeyDrop");
      Snd.lose_funky_lightning.attachSound("lose_funky_lightning");
      Snd.cage_lower.attachSound("cage_lower");
      Snd.cage_hit_ground.attachSound("cage_hit_ground");
      Snd.cage_full.attachSound("cage_full");
      Snd.levelComplete.attachSound("levelComplete");
      Snd.gameOver.attachSound("gameOver");
   }
   static function stopSounds()
   {
      var _loc2_ = Snd.SND_ARRAY.length;
      for(var _loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         Snd.SND_ARRAY[_loc1_].stop();
      }
   }
}
