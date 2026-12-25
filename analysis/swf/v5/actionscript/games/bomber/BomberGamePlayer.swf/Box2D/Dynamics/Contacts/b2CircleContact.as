package Box2D.Dynamics.Contacts
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2CircleContact extends b2Contact
   {
      
      public var m_manifold:Array = [new b2Manifold()];
      
      public function b2CircleContact(param1:b2Shape, param2:b2Shape)
      {
         super(param1,param2);
         m_manifold[0].pointCount = 0;
         m_manifold[0].points[0].normalImpulse = 0;
         m_manifold[0].points[0].tangentImpulse = 0;
      }
      
      public static function Destroy(param1:b2Contact, param2:*) : void
      {
      }
      
      public static function Create(param1:b2Shape, param2:b2Shape, param3:*) : b2Contact
      {
         return new b2CircleContact(param1,param2);
      }
      
      override public function Evaluate() : void
      {
         b2Collision.b2CollideCircle(m_manifold[0],m_shape1 as b2CircleShape,m_shape2 as b2CircleShape,false);
         if(m_manifold[0].pointCount > 0)
         {
            m_manifoldCount = 1;
         }
         else
         {
            m_manifoldCount = 0;
         }
      }
      
      override public function GetManifolds() : Array
      {
         return m_manifold;
      }
   }
}

