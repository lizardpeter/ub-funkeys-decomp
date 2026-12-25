package Box2D.Dynamics
{
   import Box2D.Collision.Shapes.b2Shape;
   
   public class b2CollisionFilter
   {
      
      public static var b2_defaultFilter:b2CollisionFilter = new b2CollisionFilter();
      
      public function b2CollisionFilter()
      {
         super();
      }
      
      public function ShouldCollide(param1:b2Shape, param2:b2Shape) : Boolean
      {
         if(param1.m_groupIndex == param2.m_groupIndex && param1.m_groupIndex != 0)
         {
            return param1.m_groupIndex > 0;
         }
         return (param1.m_maskBits & param2.m_categoryBits) != 0 && (param1.m_categoryBits & param2.m_maskBits) != 0;
      }
   }
}

