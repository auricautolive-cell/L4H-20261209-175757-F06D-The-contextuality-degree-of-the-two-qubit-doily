import Mathlib

-- Binary Pauli labels V_n from the conjecture introduction.
abbrev PauliLabel (n : ℕ) := Fin n → ZMod 2 × ZMod 2

-- The projective points of the binary symplectic geometry are its nonzero labels.
def pauliPoints (n : ℕ) : Finset (PauliLabel n) :=
  Finset.univ.erase 0

-- The form B in the conjecture introduction.
def symplecticPair {n : ℕ} (u v : PauliLabel n) : ZMod 2 :=
  ∑ j : Fin n, ((u j).1 * (v j).2 + (u j).2 * (v j).1)

-- The conjecture introduction defines L_n as the triples {u,v,u+v} with B(u,v)=0.
def isotropicLines (n : ℕ) : Finset (Finset (PauliLabel n)) :=
  (pauliPoints n).biUnion fun u =>
    ((pauliPoints n).filter fun v => u ≠ v ∧ symplecticPair u v = 0).image
      fun v => {u, v, u + v}

-- In the source's product of Pauli operators, moving X factors to the left of Z
-- factors adds two powers of i for each earlier Z and later X at one qubit.
def pauliCrossings {n : ℕ} : List (PauliLabel n) → ZMod 4
  | [] => 0
  | u :: rest => (rest.map fun v =>
      ∑ j : Fin n, ((u j).2.val : ZMod 4) * ((v j).1.val : ZMod 4)).sum
        + pauliCrossings rest

-- The source's scalar sign bit, used only on commuting zero-sum contexts.
-- Their product is -I exactly when the total phase is i^2.
noncomputable def pauliSign {n : ℕ} (C : Finset (PauliLabel n)) : ZMod 2 :=
  if (∑ v ∈ C, ∑ j : Fin n, ((v j).1.val : ZMod 4) * ((v j).2.val : ZMod 4))
      + 2 * pauliCrossings C.toList = 2
  then 1 else 0

-- The source's violation bit e_C, with additive assignments a_v = (-1)^f(v).
noncomputable def violationBit {n : ℕ}
    (f : PauliLabel n → ZMod 2) (C : Finset (PauliLabel n)) : ZMod 2 :=
  (∑ v ∈ C, f v) + pauliSign C

-- The set in the source's definition of d(C).
noncomputable def violatedContexts {n : ℕ}
    (C : Finset (Finset (PauliLabel n))) (f : PauliLabel n → ZMod 2) :
    Finset (Finset (PauliLabel n)) :=
  C.filter fun l => violationBit f l = 1

-- Contextuality degree d(C) is the minimum over all binary assignments.
-- Extending to the zero label does not change any count on the source contexts.
noncomputable def contextualityDegree {n : ℕ} (C : Finset (Finset (PauliLabel n))) : ℕ :=
  sInf (Set.range fun f : PauliLabel n → ZMod 2 => (violatedContexts C f).card)

def wishpool_target_prop : Prop :=   contextualityDegree (isotropicLines 2) = 3
