
/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
    copy this file to replace main.cj.
    This demo is used to test cangjie library. Don't use it in development.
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


func demo01(){
    var cfg = Config()
    cfg.url = "http://localhost:8761/eureka/apps"
    let rgs = EurekaRegistry().config(cfg)
    let resttemplate = RestTemplate(rgs)
    var a = FuncHandler(
        {
            context => context.responseBuilder.body("hello world")
        }
    )
    let ws = WebServer(8000,3*Duration.second, 5*Duration.second)
    .setAppName("hello")
    .handle("/fo",a)
    .registry(rgs);
    spawn { => 
      Common.sleeps(6)
      println(resttemplate.getForEntity("http://hello/fo",""))
    }
    ws.start()
}

main(): Unit{
    println("hello microbootServer")

    demo01()
    Common.sleeps(6000)
}
*/