/-!
# Digital Logic

Subject: Digital Logic (EX502). `true` means 1 and `false` means 0.
`&&` is AND, `||` is OR, `!` is NOT, `^^` is XOR.
-/

namespace DigitalLogic

/-! ## De Morgan's laws -/

/-- NOT (a AND b) equals (NOT a) OR (NOT b). -/
theorem deMorgan_and (a b : Bool) : (!(a && b)) = (!a || !b) := by
  cases a <;> cases b <;> rfl

/-- NOT (a OR b) equals (NOT a) AND (NOT b). -/
theorem deMorgan_or (a b : Bool) : (!(a || b)) = (!a && !b) := by
  cases a <;> cases b <;> rfl

/-! ## NAND is universal: it can build NOT, AND and OR -/

def nand (a b : Bool) : Bool := !(a && b)

theorem not_from_nand (a : Bool) : nand a a = !a := by
  cases a <;> rfl

theorem and_from_nand (a b : Bool) : nand (nand a b) (nand a b) = (a && b) := by
  cases a <;> cases b <;> rfl

theorem or_from_nand (a b : Bool) : nand (nand a a) (nand b b) = (a || b) := by
  cases a <;> cases b <;> rfl

/-! ## Adders -/

/-- Half adder: returns (sum, carry). -/
def halfAdder (a b : Bool) : Bool × Bool := (a ^^ b, a && b)

/-- Full adder built from two half adders and one OR gate. -/
def fullAdder (a b cin : Bool) : Bool × Bool :=
  let (s1, c1) := halfAdder a b
  let (s2, c2) := halfAdder s1 cin
  (s2, c1 || c2)

/-- The half adder circuit really adds: a + b = sum + 2 * carry. -/
theorem halfAdder_correct (a b : Bool) :
    a.toNat + b.toNat
      = (halfAdder a b).1.toNat + 2 * (halfAdder a b).2.toNat := by
  cases a <;> cases b <;> rfl

/-- The full adder circuit really adds three bits. -/
theorem fullAdder_correct (a b cin : Bool) :
    a.toNat + b.toNat + cin.toNat
      = (fullAdder a b cin).1.toNat + 2 * (fullAdder a b cin).2.toNat := by
  cases a <;> cases b <;> cases cin <;> rfl

end DigitalLogic
