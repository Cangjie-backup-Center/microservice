

@Test
public class UT02{
   @TestCase
   func stringBegin():Unit{
       var cs: String = "http://demo/api/call"
       if (cs.startsWith("http://")) {
       var sub = cs.substring(7);
       println(sub.substring(0,sub.indexOf('/').getOrThrow()))
      }

   }
}
