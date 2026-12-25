function soundOn()
{
   Main.getInstance().muteSound(false);
}
function soundOff()
{
   Main.getInstance().muteSound(true);
}
wallball.Main.getInstance().onInitialize(this);
