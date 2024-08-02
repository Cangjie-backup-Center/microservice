/*
    Copyright (c) [2023] [squallzhao]
    fountain is licensed under APACHE LICENSE, VERSION 2.0.
    You can use this software according to the terms and conditions of the APACHE LICENSE, VERSION 2.0.
    You may obtain a copy of APACHE LICENSE, VERSION 2.0 at: https://www.apache.org/licenses/LICENSE-2.0
*/
package microservice.web.http11

public class Http11Protocol{
    public static let SC_CONTINUE = 100;
    public static let SC_SWITCHING_PROTOCOLS = 101;
    public static let SC_OK = 200;
    public static let SC_CREATED = 201;
    public static let SC_ACCEPTED = 202;
    public static let SC_NON_AUTHORITATIVE_INFORMATION = 203;
    public static let SC_NO_CONTENT = 204;
    public static let SC_RESET_CONTENT = 205;
    public static let SC_PARTIAL_CONTENT = 206;
    public static let SC_MULTIPLE_CHOICES = 300;
    public static let SC_MOVED_PERMANENTLY = 301;
    public static let SC_MOVED_TEMPORARILY = 302;
    public static let SC_FOUND = 302;
    public static let SC_SEE_OTHER = 303;
    public static let SC_NOT_MODIFIED = 304;
    public static let SC_USE_PROXY = 305;
    public static let SC_TEMPORARY_REDIRECT = 307;
    public static let SC_BAD_REQUEST = 400;
    public static let SC_UNAUTHORIZED = 401;
    public static let SC_PAYMENT_REQUIRED = 402;
    public static let SC_FORBIDDEN = 403;
    public static let SC_NOT_FOUND = 404;
    public static let SC_METHOD_NOT_ALLOWED = 405;
    public static let SC_NOT_ACCEPTABLE = 406;
    public static let SC_PROXY_AUTHENTICATION_REQUIRED = 407;
    public static let SC_REQUEST_TIMEOUT = 408;
    public static let SC_CONFLICT = 409;
    public static let SC_GONE = 410;
    public static let SC_LENGTH_REQUIRED = 411;
    public static let SC_PRECONDITION_FAILED = 412;
    public static let SC_REQUEST_ENTITY_TOO_LARGE = 413;
    public static let SC_REQUEST_URI_TOO_LONG = 414;
    public static let SC_UNSUPPORTED_MEDIA_TYPE = 415;
    public static let SC_REQUESTED_RANGE_NOT_SATISFIABLE = 416;
    public static let SC_EXPECTATION_FAILED = 417;
    public static let SC_INTERNAL_SERVER_ERROR = 500;
    public static let SC_NOT_IMPLEMENTED = 501;
    public static let SC_BAD_GATEWAY = 502;
    public static let SC_SERVICE_UNAVAILABLE = 503;
    public static let SC_GATEWAY_TIMEOUT = 504;
    public static let SC_HTTP_VERSION_NOT_SUPPORTED = 505;
}

