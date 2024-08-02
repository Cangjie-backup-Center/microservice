import std.unittest.*
import std.unittest.testmacro.*
import net.http.*
import std.io.*
import encoding.url.*
import std.fs.*
import encoding.json.*


@Test
public class UT01{
   
   @TestCase
   func func01(): Unit{
       let client = Client()
       let filePath: Path = Path("./UT/register.json")
       let allBytes: Array<Byte> = File.readFrom(filePath)
       let data = String.fromUtf8(allBytes)
       var b = ByteArrayStream()
       b.write(data.toArray())
       let v2 = client.post("http://localhost:8761/eureka/apps/app01", "application/json", b)
       println(v2.status)
       println(String.fromUtf8(v2.readToEnd()))
   }
   
   @TestCase
   func func02(): Unit{
      var data:String = formatRegister("app01","127.0.0.1",3210,"MyOwn")
       let client = Client()
       var b = ByteArrayStream()
       b.write(data.toArray())
       let v2 = client.post("http://localhost:8761/eureka/apps/app01", "application/json", b)
       println(v2.status)
       println(String.fromUtf8(v2.readToEnd()))
   }
   
   func formatRegister(serviceName:String, ipAddr:String, port:Int64, dataCenterName:String):String{
        var map = JsonObject()
        var instMap = JsonObject()
        instMap.put("instanceId", JsonString(serviceName+":"+ipAddr+":"+"${port}"))
        instMap.put("app", JsonString(serviceName))
        instMap.put("ipAddr",JsonString(ipAddr))
        instMap.put("hostName",JsonString(ipAddr))
        instMap.put("status",JsonString("UP"))
        var portMap = JsonObject()
        portMap.put("$",JsonInt(port))
        portMap.put("@enabled",JsonBool(false))
        var dataCenterInfoMap = JsonObject()
        dataCenterInfoMap.put("@class",JsonString("com.netflix.appinfo.InstanceInfo$DefaultDataCenterInfo"))
        dataCenterInfoMap.put("name",JsonString(dataCenterName))
        var metaDataMap = JsonObject()
        metaDataMap.put("@class",JsonString("java.util.Collections$EmptyMap"))
        instMap.put("port",portMap)
        instMap.put("dataCenterInfo",dataCenterInfoMap)
        instMap.put("metadata",metaDataMap)
        map.put("instance",instMap)
        println(map.toJsonString())
        return map.toJsonString()
    }

}

