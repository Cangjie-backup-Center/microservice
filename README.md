<div align="center">
<h1>microservice</h1>
</div>


#### 介绍
web微服务：支持注册中心，负载均衡等机制，实现与springcloud互相调用。


#### 软件架构
软件架构说明
软件包图

<img alt="" src="docs/package.jpg" />

#### 源码目录

```shell
bin
`-- eureka-server.jar
docs
examples
├── boot
│   └── microboot.cj
└── helloworld
    ├── example_endpoint.cj
    ├── example_properties.cj
    ├── example_simple_withoutproperties.cj
    └── example_webserver_cangjielib.cj
resources
`-- application.properties
├── src
│   ├── config
│   │   ├── constant.cj
│   │   └── properties.cj
│   ├── exception
│   │   ├── connectionexception.cj
│   │   ├── exceptionclassify.cj
│   │   ├── microserviceexception.cj
│   │   ├── nomappingfindexception.cj
│   │   ├── systemexception.cj
│   │   └── unsupportexception.cj
│   ├── main.cj
│   ├── registry
│   │   ├── config.cj
│   │   ├── discovery.cj
│   │   ├── etcd.cj
│   │   ├── eureka.cj
│   │   ├── registry.cj
│   │   ├── registrymethod.cj
│   │   └── zookeeper.cj
│   ├── resttemplate
│   │   ├── eurekaclient.cj
│   │   ├── loadbalance.cj
│   │   ├── resttemplate.cj
│   │   └── roundrobbin.cj
│   ├── trace
│   │   ├── logger.cj
│   │   ├── trace.cj
│   │   └── uuid.cj
│   └── web
│       ├── application.cj
│       ├── codecs
│       │   ├── codecs.cj
│       │   ├── jsoncodecs.cj
│       │   ├── messagecodecs.cj
│       │   ├── multipartcodecs.cj
│       │   ├── urlencodedcodecs.cj
│       │   └── xmlcodecs.cj
│       ├── handler
│       │   ├── defaultexceptionhandler.cj
│       │   ├── exceptionhandler.cj
│       │   └── globalexceptionhandler.cj
│       ├── http11
│       │   ├── cookie.cj
│       │   ├── cookies.cj
│       │   ├── defaultdispatcher.cj
│       │   ├── dispatcher.cj
│       │   ├── header.cj
│       │   ├── headers.cj
│       │   ├── http11dataprocessor.cj
│       │   ├── http11dataprocessorfactory.cj
│       │   ├── http11method.cj
│       │   ├── http11protocol.cj
│       │   ├── http11req.cj
│       │   ├── http11res.cj
│       │   ├── httpcommon.cj
│       │   ├── keepalive.cj
│       │   ├── pair.cj
│       │   └── params.cj
│       ├── limit
│       │   └── limit.cj
│       ├── microbootapplication.cj
│       ├── security
│       │   ├── crossorigin.cj
│       │   └── xss.cj
│       ├── server
│       │   ├── adapter.cj
│       │   ├── cannonserver.cj
│       │   ├── defaultrouter.cj
│       │   ├── filter
│       │   ├── filterchain.cj
│       │   ├── filter.cj
│       │   ├── fitlerrouter.cj
│       │   ├── request.cj
│       │   ├── response.cj
│       │   ├── router.cj
│       │   └── servlet.cj
│       ├── socket
│       │   ├── acceptor.cj
│       │   ├── dataprocess.cj
│       │   ├── endpoint.cj
│       │   ├── eventlistener.cj
│       │   ├── eventlistenerhandler.cj
│       │   ├── socketevent.cj
│       │   ├── sockethandler.cj
│       │   └── socketwrapper.cj
│       └── web.cj
test
|-- HLT
|   `-- hlt01_serve.cj
|-- LLT
|   `-- llt_01_webserver.cj
`-- UT
    |-- register.json
    |-- ut01_registry.cj
    |-- ut02_string.cj
    |-- ut03_heartbeat.cj
    `-- ut04_discovery.cj
```
- `bin` 第三方辅助程序
- `doc` 库的设计文档、提案、库的使用文档、LLT 覆盖率报告
- `src` 库源码目录
- `resources` 配置文件目录
- `examples` 案例目录
- `test` 测试用例目录

#### 安装教程

1.  cpm build
2.  xxxx
3.  xxxx

#### 使用说明
```shell
server.name=hello
server.port=8080
server.registryAddress=http://localhost:8761/eureka/apps
server.maxConnections=2000
server.acceptCount=200
server.uriEncoding=UTF-8
server.maxHttpHeaderSize=8192
server.maxHttpBodySize=81920
server.connectionTimeout=3000
server.logging.level=info
```

#### 使用方式一 MicroBoot（自动装配，启动读取properties配置文件） 推荐！

1.  MicroBootApplication
2.  Auto Defined ExceptionHandler
3.  RestTemplate
4.  Url Router

```shell
class BootServlet <: IServlet{
    public func service(req:HttpServletRequest,res:HttpServletResponse){
        println("BootServlet called")
        var root = ResponseJsonObject()
        root.put("code", 0)
        root.put("msg", "success")
        var data = ResponseJsonObject()
        data.put("uid","123456")
        root.put("data",data)
        res.setBody(root)
    }
} 

func microbootServer(){
    let micro = MicroBootApplication()
    micro.getRouter().get("/fo", BootServlet())
    micro.run()
    println("do resttemplate call response="+micro.getRestTemplate().getForEntity("http://hello/fo",""))
}
main(): Unit{
    println("hello microbootServer")

    microbootServer()
    sleep(1000000000*6000)
}
```

### 使用方式二 ManualServer（手工装配，不读取properties配置文件）

1.  Application
2.  Registry
3.  RestTemplate
4.  Url Router

```shell
class DemoServlet <: IServlet{
    public func service(req:HttpServletRequest,res:HttpServletResponse){
        res.setBody("it is only a demo")
    }
} 

func manualServer(){
    var cfg = Config()
    cfg.url = "http://localhost:8761/eureka/apps"
    let rgs = EurekaRegistry().config(cfg)
    let ws = Application().name("hello").port(8000).registry(rgs);
    ws.getRouter().get("/fo", DemoServlet())
    spawn { => 
      sleep(1000000000*10)
      let resttemplate = RestTemplate(rgs)
      println(resttemplate.getForEntity("http://hello/fo",""))
    }
    ws.run()
}

main(): Unit{
    println("hello manualServer")
    manualServer()
    sleep(1000000000*6000)
}
```
### 基本用法

### 1. 实现服务处理器
```shell
class BootServlet <: IServlet{
    public func service(req:HttpServletRequest,res:HttpServletResponse){
    }
} 
```

### 2. 配置路由分发
```shell
micro.getRouter().get("/fo", BootServlet())
```

### 3. 获取path参数
```shell
若参数名为a,b,则 req.getParameter("a"), req.getParameter("b")
```

### 4. 获取header参数
```shell
若参数名为NAME,则 req.getAttribute("NAME")
```

### 5. 获取post参数
```shell
var input: RequestJsonObject = RequestJsonObject(req.getBodyObject())
var str = input.getString("name")
var i = input.getInt32("age")
或者 
var o  = req.getBodyObject() as JsonObject， 其中o为JsonObject 对象，使用仓颉官方库解析json
```

### 6. 设置header参数
```shell
res.setHeader("header01", "value01")
```

### 7. 获取cookie参数
```shell
若参数名为CookieName,则 req.getCookie("CookieName")，返回对象为Cookie类
```
### 8. 设置cookie参数
```shell
若Cookie类对象为c，则 res.addCookie(c)
```

### 9. 远程过程调用
```shell
public func getForEntity(url: String, data: String): String
public func getForEntity(url: String, data: String, headers: HashMap<String,String>): String
举例：micro.getRestTemplate().getForEntity("http://hello/fo","a=123&b=456")
```

### 10. 自定义全局异常处理
```shell

class AutodefinedGlobalHandler <: IExceptionHandler{
  public func handle(req: HttpServletRequest, res: HttpServletResponse, e: Exception): Unit{
     res.setBody(e.message)
     res.setStatus(500)
  }
}

GlobalExceptionHandler.setDefaultExceptionHandler(AutodefinedGlobalHandler())
```


### 11. 自定义特定类型异常处理
```shell

class NoMappingHandler <: IExceptionHandler{
  public func handle(req: HttpServletRequest, res: HttpServletResponse, e: Exception): Unit{
     res.setBody("No URL Match")
     res.setStatus(500)
  }
}

GlobalExceptionHandler.add(ExceptionClassify.NOMAPPING_FIND_EXCEPTION, NoMappingHandler())
```

### 12. 自定义Filter
```shell

public class MyFilter <: IFilter{
    public func doFilter(req: HttpServletRequest, res: HttpServletResponse, filterChain: FilterChain): Unit{
        filterChain.doFilter(req, res)   
    }
}

FilterChain.addFilterToHead(MyFilter())
```

### 13. 设置跨域
```shell
var crossOrigin = CrossOriginFilter()
crossOrigin.add("/api/test")
FilterChain.addFilterToHead(crossOrigin)
```



#### 其他问题?

1.  如何启动一个注册中心？ 
```shell
    java -jar -Deureka.server.response-cache-update-interval-ms=1 eureka-server.jar
```    
2.  可执行文件和resources/application.properties位置？
```shell
    可执行文件和resources同一级目录；application.properties放在目录resources内
```
    



