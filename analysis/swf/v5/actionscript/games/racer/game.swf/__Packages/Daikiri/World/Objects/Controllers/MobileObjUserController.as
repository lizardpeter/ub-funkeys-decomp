class Daikiri.World.Objects.Controllers.MobileObjUserController extends Daikiri.World.Objects.Controllers.MobileObjController
{
   var Movil;
   function MobileObjUserController()
   {
      super();
   }
   function ProcessControl()
   {
      if(Key.isDown(37))
      {
         this.Movil.TurnLeft();
      }
      else if(Key.isDown(39))
      {
         this.Movil.TurnRight();
      }
      else
      {
         this.Movil.TurnStraight();
      }
      if(Key.isDown(40))
      {
         this.Movil.Backwards();
      }
      else if(Key.isDown(38))
      {
         this.Movil.Accelerate();
      }
      else
      {
         this.Movil.NonAccelerate();
      }
   }
}
