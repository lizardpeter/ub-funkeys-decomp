package Box2D.Dynamics.Contacts
{
   public class b2NullContact extends b2Contact
   {
      
      public function b2NullContact()
      {
         super();
      }
      
      override public function Evaluate() : void
      {
      }
      
      override public function GetManifolds() : Array
      {
         return null;
      }
   }
}

