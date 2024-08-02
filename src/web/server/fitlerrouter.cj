/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.server
import microservice.web.server.filter.*
import microservice.trace.*
import microservice.web.server.reqres.*
import microservice.exception.*

public class FilterRouter <: IFilter{
   var router: IRouter
   public init(router: IRouter){
      this.router = router
   }
   
   public func doFilter(req: HttpServletRequest, res: HttpServletResponse, filterChain: FilterChain): Unit{

        var sevlet :Option<IServlet> = router.find(req.getMethod(), req.getUri())
        if (let Some(v) <- sevlet){
            v.service(req,res)
        } else{
            Logger.warn(req.getMethod()+" uri " + req.getUri()+" not found.")
            throw NoMappingFindException("uri " + req.getUri()+" not found")
        }
   }
}

