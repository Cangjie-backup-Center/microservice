

@Test
public class UT03{
   @TestCase
   func stringBegin():Unit{
       let client = Client()
       var b3 = ByteArrayStream()
       b3.write("".toArray())
       let v3 = client.put("http://localhost:8761/eureka/apps/app01/app01:127.0.0.1:3210", "application/json", b3)
       println(v3.status)
       println(String.fromUtf8(v3.readToEnd()))
   }
}
