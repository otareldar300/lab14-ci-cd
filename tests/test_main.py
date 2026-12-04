from app.main import add
 
def test_add():
    assert add(2, 3) == 5
 
def test_add_zero():
    assert add(5, 0) == 5
 
def test_add_negative():
    assert add(-2, 2) == 0
 
if __name__ == "__main__":
    test_add()
    test_add_zero()
    test_add_negative()
    print("All tests passed")
