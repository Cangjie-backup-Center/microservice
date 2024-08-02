/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.server.filter
import std.collection.*
import microservice.web.server.reqres.*

public class FilterChain{
    static var arr = ArrayList<IFilter>()
    private var index = 0        
    
    public func doFilter(req: HttpServletRequest, res: HttpServletResponse): Unit{
        if (index  == arr.size) {
            return
        }
        arr[index].doFilter(req,res,this) 
        index++   
    }

    public static func addFilterToHead(filter: IFilter){
        arr.insert(0,filter)
    }

    public static func addFilterToLast(filter: IFilter){
        arr.append(filter)
    }
}
