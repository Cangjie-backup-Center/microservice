/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.codecs

public class MessageCodecs {
    static var icodecs: ICodecs = JsonCodecs()
    public static func setCodecs(c: ICodecs){
        icodecs = c
    }
    public static func getCodecs(): ICodecs{
        return icodecs
    }    
}

