/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
    copy this file to replace main.cj
*/

/*
import net.http.*
import std.io.*
import encoding.url.*
import std.fs.*
import encoding.json.*
import microservice.web.*
import microservice.registry.*
import microservice.resttemplate.*
import microservice.web.http11.*
import microservice.web.socket.*
import microservice.web.server.*
import microservice.web.server.reqres.*
import microservice.config.*
import microservice.web.codecs.*
import microservice.web.handler.*
import microservice.exception.*
import microservice.common.*

class DemoServlet <: IServlet{
    public func service(req:HttpServletRequest,res:HttpServletResponse){
        println("DemoServlet called")
        res.setBody("it is only a demo")
    }
} 

func simpleServer(){
    var cfg = Config()
    cfg.url = "http://localhost:8761/eureka/apps"
    let rgs = EurekaRegistry().config(cfg)
    let ws = Application().name("hello").port(8000).registry(rgs);
    ws.getRouter().get("/fo", DemoServlet())
    spawn { => 
      Common.sleeps(10)
      let resttemplate = RestTemplate(rgs)
      resttemplate.getRefer().add("hello")
      resttemplate.start()
      println(resttemplate.getForEntity("http://hello/fo",""))
    }
    ws.run()
}

main(): Unit{
    println("hello simpleServer")
    simpleServer()
    Common.sleeps(6000)
}
*/