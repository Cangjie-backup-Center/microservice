/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.socket

import std.socket.*
public class SocketHandler {
    let dataprocessor: IDataProcessor
    public init(dataprocessor: IDataProcessor){
        this.dataprocessor = dataprocessor
    }

    public func run(socket: TcpSocket){
       let wrapper = SocketWrapper(socket)
       var ret = true
       while(ret){
            ret = dataprocessor.process(wrapper);
       }
       wrapper.close();
    }
}




