from org_internal.greeter import greet

def test_greet():
    assert "Olá" in greet("Teste")
