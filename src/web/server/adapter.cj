/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.server
import microservice.web.http11.*
import microservice.exception.*
import microservice.web.handler.*
import microservice.web.server.filter.*
import microservice.web.server.reqres.*

public class AdapterDispatcher <: IDispatcher{
    var router: IRouter

    public init(router: IRouter){
        this.router = router
        FilterChain.addFilterToLast(FilterRouter(router))
    }

    public func dispatch(req: Http11Req, res: Http11Res): Unit{

        var r = HttpServletRequest(req)
        var q = HttpServletResponse(res)

        try{
            var filterChain = FilterChain()
            filterChain.doFilter(r,q)
        } catch (e: Exception){
            GlobalExceptionHandler.handleException(r,q,e)
        }
    }
}


