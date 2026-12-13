namespace Common

abbrev Val := BitVec 32

#eval (1 : Val) + 2
#eval (0xFFFFFFFF : Val) + 1
#eval (-1 : Val)

end Common
