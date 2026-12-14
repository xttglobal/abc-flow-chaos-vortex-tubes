/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState110
import ABCFlow.Leg7Data.Q3TangentState109
import ABCFlow.Leg7Trace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-27691174803665 : ℚ) / 1152921504606846976, (-479947823543 : ℚ) / 576460752303423488⟩, ⟨(-486685170430045 : ℚ) / 1152921504606846976, (-414510525684723 : ℚ) / 1152921504606846976⟩, ⟨(-274310578081785 : ℚ) / 576460752303423488, (-476585010253009 : ℚ) / 1152921504606846976⟩], ![⟨(14682086118177 : ℚ) / 576460752303423488, (63892681606625 : ℚ) / 576460752303423488⟩, ⟨(-1761906178745233 : ℚ) / 1152921504606846976, (-1487817957646643 : ℚ) / 1152921504606846976⟩, ⟨(-481065972921255 : ℚ) / 288230376151711744, (-1664114948118895 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg7Trace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
