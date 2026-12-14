/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState33
import ABCFlow.Leg4Data.Q3TangentState32
import ABCFlow.Leg4Trace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(4815653317877 : ℚ) / 576460752303423488, (11081162112539 : ℚ) / 1152921504606846976⟩, ⟨(-2121769838309 : ℚ) / 576460752303423488, (-3402050186465 : ℚ) / 1152921504606846976⟩, ⟨(7327896467181 : ℚ) / 1152921504606846976, (8247447509377 : ℚ) / 1152921504606846976⟩], ![⟨(10626330595153 : ℚ) / 576460752303423488, (3847303406167 : ℚ) / 144115188075855872⟩, ⟨(-777384028687895 : ℚ) / 1152921504606846976, (-766210058984981 : ℚ) / 1152921504606846976⟩, ⟨(-700346446707603 : ℚ) / 1152921504606846976, (-696525644917693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg4Trace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
