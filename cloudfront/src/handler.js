function handler(event) {
    var request = event.request;
    var host = request.headers.host.value;

    if (host === "${domain_name}") {
        return request;
    }

    return {
        statusCode: 404,
        statusDescription: "Not Found",
        headers: {
            "content-type": {
                value: "text/plain"
            }
        },
        body: "Not Found"
    };
}