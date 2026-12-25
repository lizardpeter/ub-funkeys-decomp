class Daikiri.Game.UIManager
{
   var soundTransmission = 0;
   var arrTransmissions = new Array(0, 14, 28, 38, 47, 55, 70);
   var arrBaseRotation = new Array(0, 80, 100, 110, 125, 140);
   var revDuration = 1.08;
   var blnAllowShiftSnd = true;
   function UIManager(uiMClip)
   {
      this.iuMovieClip = uiMClip;
      this.miniMapClip = this.iuMovieClip.miniMapContainer;
   }
   function Start(competition, totalcars, totalLaps, minimapPath)
   {
      this.iuMovieClip.mcPosition.nro = "1";
      this.iuMovieClip.laps.nro = "1";
      this.iuMovieClip.laps.totallaps = totalLaps == null ? "-" : totalLaps;
      this.iuMovieClip.mcPosition.tot = totalcars;
      if(totalcars == 1)
      {
         this.iuMovieClip.mcPosition._visible = false;
      }
      this.iuMovieClip.practice_menu._visible = !competition;
      this.iuMovieClip.timer.mil = "000";
      this.iuMovieClip.timer.seg = "00";
      this.iuMovieClip.timer.min = "00";
   }
   function SetMinimapDots(mobileObjects)
   {
      for(var _loc2_ = 0; _loc2_ < mobileObjects.length; _loc2_++)
      {
         _loc4_ = this.miniMapClip.attachMovie("Dot", "dot_" + _loc2_, 1000 - _loc2_);
         this.miniMapClip["dot_" + _loc2_]._x = mobileObjects[_loc2_].Physics.Position.x / 100;
         this.miniMapClip["dot_" + _loc2_]._y = mobileObjects[_loc2_].Physics.Position.y / 100;
      }
      this.SetColor(this.miniMapClip.dot_0, 0, 210, 0, 50, 0, 0, 100, 0);
      this.SetColor(this.miniMapClip.dot_1, 100, -255, 100, -255, 100, -255, 60, 0);
      this.SetColor(this.miniMapClip.dot_2, 100, -255, 100, -255, 100, -255, 60, 0);
      this.SetColor(this.miniMapClip.dot_3, 100, -255, 100, -255, 100, -255, 60, 0);
   }
   function SetCarPosition(pos)
   {
      this.iuMovieClip.mcPosition.nro = pos;
   }
   function getTransmission(speed)
   {
      for(var _loc2_ = 0; _loc2_ <= 5 && this.arrTransmissions[_loc2_] <= speed; _loc2_++)
      {
      }
      _loc2_ += (speed - this.arrTransmissions[_loc2_ - 1]) / (this.arrTransmissions[_loc2_] - this.arrTransmissions[_loc2_ - 1]);
      return _loc2_;
   }
   function SetGauges(speed)
   {
      this.iuMovieClip.arrows.speed._rotation = speed * 160 / 52;
      var _loc6_ = 200;
      var _loc10_ = undefined;
      var _loc11_ = undefined;
      var _loc4_ = this.getTransmission(speed);
      var _loc12_ = _loc4_ - Math.floor(_loc4_);
      _loc4_ = Math.floor(_loc4_);
      var _loc8_ = this.arrTransmissions[_loc4_];
      var _loc7_ = this.arrTransmissions[_loc4_ - 1];
      _loc6_ = this.arrBaseRotation[_loc4_ - 1];
      _loc10_ = (speed - _loc7_) * 100 / (_loc8_ - _loc7_);
      _loc11_ = 200 - _loc6_;
      var _loc5_ = this.iuMovieClip.arrows.rpm._rotation;
      if(_loc5_ < 0)
      {
         _loc5_ += 360;
      }
      _loc5_ += (_loc6_ + _loc10_ * _loc11_ / 100 - _loc5_) / 6;
      this.iuMovieClip.arrows.rpm._rotation = _loc5_;
      if(Key.isDown(38))
      {
         if(_loc4_ != this.soundTransmission)
         {
            this.soundTransmission = _loc4_;
            this.playTransmissionSound(this.soundTransmission);
            if(this.blnAllowShiftSnd)
            {
               this.blnAllowShiftSnd = false;
               _global.setTimeout(this, "allowShiftSnd", 2000);
               _root.soundObj.PlaySound("shift", 0, 1);
            }
         }
      }
   }
   function allowShiftSnd()
   {
      this.blnAllowShiftSnd = true;
   }
   function playTransmissionSound(soundTransmission)
   {
      _root.soundObj.revToMed.stop();
      _root.soundObj.revToHigh.stop();
      _root.soundObj.engineMed.stop();
      _root.soundObj.engineHigh.stop();
      _root.soundObj.engineIdle.stop();
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      if(soundTransmission <= 2)
      {
         _loc2_ = "revToMed";
         _loc4_ = "engineMed";
         _loc3_ = 40 + 20 * soundTransmission;
      }
      else
      {
         _loc2_ = "revToHigh";
         _loc4_ = "engineHigh";
         _loc3_ = 40 + 10 * soundTransmission;
      }
      _root.soundObj.PlaySound(_loc2_, 0, 1, _loc3_);
      _root.soundObj.PlaySound(_loc4_, 0, 1000, 5);
      if(_loc2_ == "revToMed")
      {
         _root.soundObj[_loc2_].onSoundComplete = function()
         {
            _root.soundObj.engineMed.setVolume(80);
         };
      }
      else
      {
         _root.soundObj[_loc2_].onSoundComplete = function()
         {
            _root.soundObj.engineHigh.setVolume(80);
         };
      }
   }
   function MoveMinimapDot(mobileObjects, mobileobjindex)
   {
      this.miniMapClip["dot_" + mobileobjindex.toString()]._x = mobileObjects[mobileobjindex].Physics.Position.x / 100;
      this.miniMapClip["dot_" + mobileobjindex.toString()]._y = mobileObjects[mobileobjindex].Physics.Position.y / 100;
   }
   function ShowAlertPoint(alertId)
   {
      this.iuMovieClip.alertAnim.alerts.gotoAndStop(alertId);
      this.iuMovieClip.alertAnim.gotoAndPlay(2);
   }
   function PlayRaceCompletedAnimation(totaltime, plc)
   {
      this.iuMovieClip.raceCompleted.play();
      this.iuMovieClip.raceCompleted.totaltime.mil = totaltime.MillisecondsStr;
      this.iuMovieClip.raceCompleted.totaltime.seg = totaltime.SecondsStr;
      this.iuMovieClip.raceCompleted.totaltime.min = totaltime.MinutesStr;
      var _loc2_ = undefined;
      switch(plc)
      {
         case 1:
            _loc2_ = "first";
            break;
         case 2:
            _loc2_ = "second";
            break;
         case 3:
            _loc2_ = "third";
            break;
         case 4:
            _loc2_ = "fourth";
            break;
         case 5:
            _loc2_ = "fifth";
            break;
         case 6:
            _loc2_ = "sixth";
            break;
         case 7:
            _loc2_ = "seventh";
            break;
         case 8:
            _loc2_ = "eighth";
            break;
      }
      this.iuMovieClip.raceCompleted.place = _loc2_ + " place";
   }
   function SetLapNumber(number)
   {
      this.iuMovieClip.laps.nro = number;
   }
   function LapCompleted(currentlap, lapnumber, bestLap)
   {
      this.iuMovieClip.lapCompleted.timebestlap.mil = currentlap.MillisecondsStr;
      this.iuMovieClip.lapCompleted.timebestlap.seg = currentlap.SecondsStr;
      this.iuMovieClip.lapCompleted.timebestlap.min = currentlap.MinutesStr;
      this.iuMovieClip.lapCompleted.lapanim.nro = lapnumber;
      this.iuMovieClip.best.mil = bestLap.MillisecondsStr;
      this.iuMovieClip.best.seg = bestLap.SecondsStr;
      this.iuMovieClip.best.min = bestLap.MinutesStr;
      this.iuMovieClip.lapCompleted.bestlap._visible = bestLap == currentlap;
      this.iuMovieClip.lapCompleted.play();
   }
   function SetTimer(tmpTime)
   {
      this.iuMovieClip.timer.mil = tmpTime.MillisecondsStr;
      this.iuMovieClip.timer.seg = tmpTime.SecondsStr;
      this.iuMovieClip.timer.min = tmpTime.MinutesStr;
   }
   function SetColor(mc, ra, rb, ga, gb, ba, bb, aa, ab) /*: 12 3 7 6 5 4 9 8 11 10 */
   {
      var _loc1_ = new Object();
      _loc1_.ra = ra;
      _loc1_.rb = rb;
      _loc1_.ga = ga;
      _loc1_.gb = gb;
      _loc1_.ba = ba;
      _loc1_.bb = bb;
      _loc1_.aa = aa;
      _loc1_.ab = ab;
      var _loc2_ = new Color(mc);
      _loc2_.setTransform(_loc1_);
   }
   function ShowOffTrackMessage(timeleft)
   {
      this.iuMovieClip.offtrack.gotoAndStop(timeleft + 1);
   }
}
