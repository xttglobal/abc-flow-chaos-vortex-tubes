/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState27
import ABCFlow.Leg4Data.Q1TangentState26
import ABCFlow.Leg4Trace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(541651220381 : ℚ) / 144115188075855872, (4929692121241 : ℚ) / 1152921504606846976⟩, ⟨(-1019266525619 : ℚ) / 1152921504606846976, (-784685197179 : ℚ) / 1152921504606846976⟩, ⟨(3860888016909 : ℚ) / 1152921504606846976, (133505835241 : ℚ) / 36028797018963968⟩], ![⟨(-11955525046243 : ℚ) / 576460752303423488, (-16628439948237 : ℚ) / 1152921504606846976⟩, ⟨(-691159722676069 : ℚ) / 1152921504606846976, (-667405677883365 : ℚ) / 1152921504606846976⟩, ⟨(-323988683199347 : ℚ) / 576460752303423488, (-156613985246099 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg4Trace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
