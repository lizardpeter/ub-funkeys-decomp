function gamePause(flag)
{
   game.Pause = flag;
   if(flag)
   {
      _quality = "HIGH";
   }
   else
   {
      _quality = "LOW";
   }
}
function renderStaticObjects()
{
   var _loc2_ = world.StaticObjects;
   var _loc3_ = _loc2_.length;
   var _loc1_;
   var _loc6_ = world.MobileObjects[0].Physics.Position.x;
   var _loc4_ = world.MobileObjects[0].Physics.Position.y;
   var _loc5_ = world.StaticObjectsFront.length;
   _loc1_ = 0;
   while(_loc1_ < _loc3_)
   {
      if(Math.abs(_loc2_[_loc1_].Position.x - _loc6_) < 1900 && Math.abs(_loc2_[_loc1_].Position.y - _loc4_) < 1400 || (_loc2_[_loc1_].Id == 16 || _loc2_[_loc1_].Id == 17))
      {
         if(!_loc2_[_loc1_].HasClip)
         {
            if(_loc1_ >= _loc5_)
            {
               _loc2_[_loc1_].StaticObjMovieClip = terrain.backContainer.attachMovie("staticObject","static" + world.visObjsCnt,_loc2_[_loc1_].Depth);
            }
            else
            {
               _loc2_[_loc1_].StaticObjMovieClip = terrain.frontContainer.attachMovie("staticObject","static" + world.visObjsCnt,_loc2_[_loc1_].Depth);
            }
            _loc2_[_loc1_].Render();
            if(_loc2_[_loc1_].StaticObjMovieClip.mcAnimation._x != undefined)
            {
               trace("\t\t\tANIMATED OBJECT");
               setTimeout(_loc2_[_loc1_].StaticObjMovieClip.mcAnimation,"gotoAndPlay",1300,1);
            }
            _loc2_[_loc1_].HasClip = true;
            world.visObjsCnt++;
         }
      }
      else if(_loc2_[_loc1_].HasClip && _loc2_[_loc1_].Id != 16 && _loc2_[_loc1_].Id != 17)
      {
         _loc2_[_loc1_].StaticObjMovieClip.removeMovieClip();
         _loc2_[_loc1_].HasClip = false;
         world.visObjsCnt--;
      }
      _loc1_ = _loc1_ + 1;
   }
}
game.StartRace();
mcCountDown.gotoAndPlay(2);
var soundObj = Daikiri.Game.SoundManager.GetInstance();
Daikiri.Game.SoundManager.GetInstance().Initialize(this.soundsmovieclip);
Daikiri.Game.SoundManager.GetInstance().SoundsOn = true;
_quality = "LOW";
this._visible = true;
var world = game.track.world;
var car = game.movil;
var sndCtrl = Daikiri.Game.SoundManager.GetInstance();
var controllerSound = new Sound(this.soundsmovieclip);
var blnJump = false;
var blnBlades = false;
var blnHook = false;
var toSendScore = 0;
ui.tricks = tricksCount;
_parent.gameStart();
renderStaticObjects();
var sObjInt = setInterval(this,"renderStaticObjects",1000);
soundObj.PlaySound("engineIdle",0,100,100);
var sndRevToMed = new Sound(soundsmovieclip.createEmptyMovieClip("sndRevToMed",3000));
sndRevToMed.attachSound("engineMed");
var keyList = new Object();
var keyList2 = new Object();
var upKeyPressed = false;
Key.addListener(keyList);
Key.addListener(keyList2);
keyList.onKeyDown = function()
{
   if(game.RaceFinished || (Key.getCode() != 38 || upKeyPressed))
   {
      return undefined;
   }
   upKeyPressed = true;
   var _loc1_ = game.uiManager.getTransmission(game.movil.Speed);
   var _loc2_ = Math.floor(_loc1_);
   _loc1_ -= _loc2_;
   _loc1_ *= game.uiManager.revDuration;
   game.uiManager.soundTransmission = _loc2_;
   game.uiManager.playTransmissionSound(_loc2_);
};
keyList2.onKeyUp = function()
{
   if(game.RaceFinished || (Key.getCode() != 38 || !upKeyPressed))
   {
      return undefined;
   }
   upKeyPressed = false;
   soundObj.revToMed.stop();
   soundObj.revToHigh.stop();
   soundObj.engineMed.stop();
   soundObj.engineHigh.stop();
   soundObj.PlaySound("engineIdle",0,10000,100);
};
var i = 1;
while(i < game.track.world.MobileObjects.length)
{
   game.track.world.MobileObjects[i].Physics.SurfaceInfo.slipperyLimit = 180;
   i++;
}
