import Mathlib

/-- The old stack is read from top to bottom. A new pattern must start with `x`.
    The other two entries come from an adjacent pair of the old stack. -/
def ZhaoTableFour.blocksPush (x : ℕ) (stack : List ℕ) : Bool :=
  (stack.zip stack.tail).any fun (y, z) =>
    decide ((x < y ∧ y < z) ∨ (y < x ∧ x < z))

/-- Return the entries popped before pushing `x`, followed by the new stack. -/
def ZhaoTableFour.push (x : ℕ) : List ℕ → List ℕ × List ℕ
  | [] => ([], [x])
  | y :: rest =>
      if ZhaoTableFour.blocksPush x (y :: rest) then
        let (popped, newStack) := ZhaoTableFour.push x rest
        (y :: popped, newStack)
      else
        ([], x :: y :: rest)

def ZhaoTableFour.stackSort : List ℕ → List ℕ → List ℕ
  | [], stack => stack
  | x :: input, stack =>
      let (popped, newStack) := ZhaoTableFour.push x stack
      popped ++ ZhaoTableFour.stackSort input newStack

/-- Detect a classical 231 occurrence whose first entry is `x`. -/
def ZhaoTableFour.contains231StartingWith (x : ℕ) : List ℕ → Bool
  | [] => false
  | y :: rest =>
      (decide (x < y) && rest.any (fun z => decide (z < x))) ||
        ZhaoTableFour.contains231StartingWith x rest

def ZhaoTableFour.avoids231 : List ℕ → Bool
  | [] => true
  | x :: rest =>
      !ZhaoTableFour.contains231StartingWith x rest && ZhaoTableFour.avoids231 rest

def ZhaoTableFour.sortableCount (n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Equiv.Perm (Fin n))).filter fun π =>
    let input := List.ofFn fun i : Fin n => (π i).val + 1
    ZhaoTableFour.avoids231 (ZhaoTableFour.stackSort input []) = true).card

/-- William Zhao, arXiv:2410.17057v1, Section 5, Table 4, first Catalan pair. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ZhaoTableFour.sortableCount n = catalan n
