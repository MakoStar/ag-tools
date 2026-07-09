import lupa
from lupa import LuaRuntime

lua = LuaRuntime(unpack_returned_tuples=True)

# with open("./StoryCfg.lua", encoding="utf-8") as StoryCfg_file:
#     storyCfg_code = StoryCfg_file.read()
#     test = lua.execute(storyCfg_code)
#     print(list(test))
#     print(list(test.values()))

def py_func(p):
    return 'hello ' + str(p)


# execute无返回，打印出来是None
lua.execute('var_before="a";print(var_before);')

# eval返回的是一个lua call到py call的映射
pycall = lua.eval('function(pyfunc,param1) var_before=pyfunc(param1) end')

pycall(py_func, 'b')

lua.execute('print(var_before)')