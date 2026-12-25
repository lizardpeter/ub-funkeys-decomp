class Snd
{
   static var blaster1;
   static var blaster2;
   static var burnLight;
   static var cage_full;
   static var cage_hit_ground;
   static var cage_lower;
   static var flySound;
   static var funkeyDrop;
   static var funkeyPicked;
   static var gameOver;
   static var helicopterDie;
   static var helicopterLoop;
   static var laserBeam;
   static var levelComplete;
   static var lose_funky_lightning;
   static var score;
   static var splashSound;
   static var SND_ARRAY = new Array();
   function Snd()
   {
      splashSound = new Sound(_root.mcBg);
      flySound = new Sound(_root.mcBg);
      blaster1 = new Sound(_root.mcBg);
      funkeyPicked = new Sound(_root.mcBg);
      blaster2 = new Sound(_root.mcBg);
      burnLight = new Sound(_root.mcBg);
      helicopterDie = new Sound(_root.newRound);
      score = new Sound(_root.mcBg);
      helicopterLoop = new Sound(_root.mcBg);
      laserBeam = new Sound(_root.mcBg);
      funkeyDrop = new Sound(_root.mcBg);
      cage_hit_ground = new Sound(_root.mcBg);
      cage_lower = new Sound(_root.mcBg);
      lose_funky_lightning = new Sound(_root.mcBg);
      cage_full = new Sound(_root.mcBg);
      gameOver = new Sound(_root.newRound);
      levelComplete = new Sound(_root.newRound);
      SND_ARRAY = [blaster1,burnLight,score,laserBeam,funkeyDrop];
      blaster1.attachSound("blaster1");
      funkeyPicked.attachSound("funkeyPicked");
      burnLight.attachSound("burnLight");
      helicopterDie.attachSound("helicopterDie");
      score.attachSound("score");
      helicopterLoop.attachSound("helicopterLoop");
      laserBeam.attachSound("laserBeam");
      funkeyDrop.attachSound("funkeyDrop");
      lose_funky_lightning.attachSound("lose_funky_lightning");
      cage_lower.attachSound("cage_lower");
      cage_hit_ground.attachSound("cage_hit_ground");
      cage_full.attachSound("cage_full");
      levelComplete.attachSound("levelComplete");
      gameOver.attachSound("gameOver");
   }
   static function stopSounds()
   {
      var _loc2_ = SND_ARRAY.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc2_)
      {
         SND_ARRAY[_loc1_].stop();
         _loc1_ = _loc1_ + 1;
      }
   }
}
