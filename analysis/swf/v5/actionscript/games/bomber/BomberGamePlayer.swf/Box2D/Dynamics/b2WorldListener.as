package Box2D.Dynamics
{
   import Box2D.Dynamics.Joints.b2Joint;
   
   public class b2WorldListener
   {
      
      public static var b2_freezeBody:uint = 0;
      
      public static var b2_destroyBody:uint = 1;
      
      public function b2WorldListener()
      {
         super();
      }
      
      public function NotifyJointDestroyed(param1:b2Joint) : void
      {
      }
      
      public function NotifyBoundaryViolated(param1:b2Body) : uint
      {
         return b2_freezeBody;
      }
   }
}

