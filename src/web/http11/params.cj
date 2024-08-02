/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.http11
import std.collection.*
import microservice.trace.*

public class Params{
    var map = HashMap<String, String>()

    public func load(s: String): Unit{
        var arr = s.split('&')
        for(i in 0..arr.size){
            var p = arr[i].split('=')
            map.put(p[0],p[1])
        }
    }

    public func get(key: String): Option<String>{
        return map.get(key).getOrThrow()
    }
    
     public func dump(){
        for ( (k,v) in map){
            Logger.trace("Params name="+k+",value="+v)
        }
    }
}
