class Daikiri.World.Objects.Controllers.MobileObjController
{
   var Movil;
   var process = false;
   function MobileObjController()
   {
   }
   function Control(movil)
   {
      this.Movil = movil;
   }
   function ProcessControl()
   {
   }
   function Start()
   {
      this.process = true;
   }
   function Stop()
   {
      this.process = false;
   }
}
