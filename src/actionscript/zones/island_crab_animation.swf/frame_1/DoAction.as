function stopIt()
{
   allowPlaying = false;
   mcBall.stop();
   mcCrab.stop();
   mcCrab.mcCrab.stop();
}
function playIt()
{
   allowPlaying = true;
   mcBall.play();
   mcCrab.play();
   mcCrab.mcCrab.play();
}
var allowPlaying = false;
stopIt();
