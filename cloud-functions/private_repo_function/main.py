import functions_framework
from shared_library_repo.org_internal.greeter import greet

@functions_framework.http
def hello(request):
    name = request.args.get("name", "mundo")
    return {"message": greet(name)}
