function pause()
{
   body.stop();
   body.sm1.pause();
   body.sm2.pause();
   body.sm3.pause();
   body.sm4.pause();
   _global.myPrettyPonyGame.ufo_dead_s.stop();
}
function contin()
{
   body.play();
   body.sm1.contin();
   body.sm2.contin();
   body.sm3.contin();
   body.sm4.contin();
   _global.myPrettyPonyGame.ufo_dead_s.play();
}
