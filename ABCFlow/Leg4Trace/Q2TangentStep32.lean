/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState33
import ABCFlow.Leg4Data.Q2TangentState32
import ABCFlow.Leg4Trace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(9634506524585 : ℚ) / 1152921504606846976, (11085021182359 : ℚ) / 1152921504606846976⟩, ⟨(-4246567171049 : ℚ) / 1152921504606846976, (-1702242943349 : ℚ) / 576460752303423488⟩, ⟨(7330061331429 : ℚ) / 1152921504606846976, (4125035732587 : ℚ) / 576460752303423488⟩], ![⟨(1318930838845 : ℚ) / 72057594037927936, (30608006609459 : ℚ) / 1152921504606846976⟩, ⟨(-388417976622027 : ℚ) / 576460752303423488, (-765705363984983 : ℚ) / 1152921504606846976⟩, ⟨(-349981694138891 : ℚ) / 576460752303423488, (-696165153734053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg4Trace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
