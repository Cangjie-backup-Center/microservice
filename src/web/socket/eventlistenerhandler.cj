/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.socket

public class EventListenerHandler{
    static var openedListener = Option<IEventListener>.None
    static var closedListener =  Option<IEventListener>.None

    public static func setOpenedListener(l:IEventListener){
        openedListener = l
    }

    public static func setClosedListener(l:IEventListener){
        closedListener = l
    }

    public static func getOpenedListener(): IEventListener{
        return openedListener.getOrThrow()
    }

    public static func getClosedListener(): IEventListener{
        return closedListener.getOrThrow()
    }

}
