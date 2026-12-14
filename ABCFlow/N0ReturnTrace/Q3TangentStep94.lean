/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState95
import ABCFlow.N0ReturnData.Q3TangentState94
import ABCFlow.N0ReturnTrace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-111703136283685 : ℚ) / 576460752303423488, (-94953287717831 : ℚ) / 576460752303423488⟩, ⟨(-1162969943851557 : ℚ) / 1152921504606846976, (-1072014284708985 : ℚ) / 1152921504606846976⟩, ⟨(-1198709960503435 : ℚ) / 1152921504606846976, (-1107017213552229 : ℚ) / 1152921504606846976⟩], ![⟨(-798424809185365 : ℚ) / 1152921504606846976, (-689212860949271 : ℚ) / 1152921504606846976⟩, ⟨(-528766907480103 : ℚ) / 144115188075855872, (-3885716142124895 : ℚ) / 1152921504606846976⟩, ⟨(-1053512174771087 : ℚ) / 288230376151711744, (-482271909342027 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.N0ReturnTrace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
