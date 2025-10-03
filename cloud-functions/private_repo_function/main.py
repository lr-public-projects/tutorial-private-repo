import functions_framework
import http
import json

from flask import make_response

from shared_library_repo.org_internal.greeter import greet

@functions_framework.http
def hello(request):
    name = request.args.get("name", "mundo")
    return make_response(
        json.dumps({"message": greet(name)}, ensure_ascii=False),
        http.HTTPStatus.OK
    )
