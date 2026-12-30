#version
inductive MyNat where
| zero
| succ (n: MyNat)

#check MyNat.zero
#check MyNat.succ

#check MyNat.succ .zero

def MyNat.one := MyNat.succ .zero
def MyNat.two := MyNat.succ .one

def MyNat.add(m n : MyNat): MyNat :=
  match n with
  | .zero => m
  | .succ n => MyNat.succ (MyNat.add m n)

set_option pp.fieldNotation.generalized false
#check MyNat.add .one .one = .two

#reduce MyNat.add .one .one
#reduce MyNat.two

example : MyNat.add .one .one = .two := by
  rfl

example(n : MyNat) : MyNat.add n .zero = n := by
  rfl
