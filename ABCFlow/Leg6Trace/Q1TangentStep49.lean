/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState50
import ABCFlow.Leg6Data.Q1TangentState49
import ABCFlow.Leg6Trace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(-607720690121 : ℚ) / 1152921504606846976, (1248259242085 : ℚ) / 576460752303423488⟩, ⟨(-30598968042347 : ℚ) / 1152921504606846976, (-14034850688485 : ℚ) / 576460752303423488⟩, ⟨(10180341432381 : ℚ) / 576460752303423488, (23042181575051 : ℚ) / 1152921504606846976⟩], ![⟨(95882888869555 : ℚ) / 1152921504606846976, (61146072567307 : ℚ) / 576460752303423488⟩, ⟨(-153163995755287 : ℚ) / 1152921504606846976, (-104180511389921 : ℚ) / 1152921504606846976⟩, ⟨(487871778494105 : ℚ) / 1152921504606846976, (491304065696725 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg6Trace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
