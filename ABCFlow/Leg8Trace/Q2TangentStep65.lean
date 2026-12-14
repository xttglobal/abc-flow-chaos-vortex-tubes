/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState66
import ABCFlow.Leg8Data.Q2TangentState65
import ABCFlow.Leg8Trace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(303312954652033 : ℚ) / 576460752303423488, (664961874709431 : ℚ) / 1152921504606846976⟩, ⟨(-634584416393753 : ℚ) / 1152921504606846976, (-72738941289903 : ℚ) / 144115188075855872⟩, ⟨(26060111782371 : ℚ) / 72057594037927936, (239124463911691 : ℚ) / 576460752303423488⟩], ![⟨(3042099188147197 : ℚ) / 1152921504606846976, (1688341647482777 : ℚ) / 576460752303423488⟩, ⟨(-3616939394077925 : ℚ) / 1152921504606846976, (-3298669495082749 : ℚ) / 1152921504606846976⟩, ⟨(2476232609526565 : ℚ) / 1152921504606846976, (1388989284082829 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg8Trace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
