class Race.World.Objects.Controllers.MobileObjRcingAIController extends Race.World.Objects.Controllers.MobileObjController
{
   var arriveAt;
   function MobileObjRcingAIController()
   {
      super();
   }
   function Control(movil)
   {
      super.Control(movil);
      this.arriveAt = new Race.World.Objects.Controllers.Behaviors.ArriveAt();
      this.arriveAt.Control(movil);
   }
   function ProcessControl()
   {
      this.arriveAt.ProcessControl();
   }
}
