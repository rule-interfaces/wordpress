public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_Reply
import IETF_RFC_9110

extension WordPress.API.Entries: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "wp-json/wp/v2"
        WordPress.Entry.Page.Part()
    }
}
