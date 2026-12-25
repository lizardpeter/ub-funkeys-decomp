class Daikiri.World.Objects.Controllers.MobileObjRcingAIController extends Daikiri.World.Objects.Controllers.MobileObjController
{
   var ArriveAt;
   function MobileObjRcingAIController()
   {
      super();
   }
   function Control(movil)
   {
      super.Control(movil);
      this.ArriveAt = new Daikiri.World.Objects.Controllers.Behaviors.ArriveAt();
      this.ArriveAt.Control(movil);
   }
   function ProcessControl()
   {
      this.ArriveAt.ProcessControl();
   }
}
