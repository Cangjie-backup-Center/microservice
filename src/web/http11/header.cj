/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.http11

public class Header{
    public var key = Option<String>.None
    public var value = Option<String>.None

    public func parse(line: String): Bool{
        let index = line.indexOf(':')
        if (let Some(v) <- index){
            this.key = line[0..v]
            this.value = line[v+1..].trimAsciiLeft()
            return true;
        }
        return false;
    }

    public func setKV(key: String, value: String){
        this.key = key
        this.value = value
    }
}

