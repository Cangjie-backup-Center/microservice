

@Test
public class UT04{
   @TestCase
   func stringBegin():Unit{
       let client = Client()
       let m = RequestMethod.GET
       let r :Request = Request(m,"http://localhost:8761/eureka/apps/app01")
       r.header.add("Accept","application/json")
       let v5 = client.send(r)
       println(v5.status)
       println(String.fromUtf8(v5.readToEnd()))

   }
}
