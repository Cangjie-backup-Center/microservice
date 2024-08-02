/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.resttemplate
import std.collection.*

interface Interceptor{
   func getForEntity(url: String, data: String, headers: HashMap<String,String>): String;
   func getForEntity(url: String, data: String): String;
}
