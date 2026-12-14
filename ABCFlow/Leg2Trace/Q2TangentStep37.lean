/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState38
import ABCFlow.Leg2Data.Q2TangentState37
import ABCFlow.Leg2Trace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(11255741492663 : ℚ) / 576460752303423488, (6532132875549 : ℚ) / 288230376151711744⟩, ⟨(-6764942042529 : ℚ) / 576460752303423488, (-2772882834333 : ℚ) / 288230376151711744⟩, ⟨(15705722031893 : ℚ) / 1152921504606846976, (9031186276375 : ℚ) / 576460752303423488⟩], ![⟨(104221018633689 : ℚ) / 1152921504606846976, (31550665421183 : ℚ) / 288230376151711744⟩, ⟨(-803094853458663 : ℚ) / 1152921504606846976, (-799635422714519 : ℚ) / 1152921504606846976⟩, ⟨(-316760668934093 : ℚ) / 576460752303423488, (-303020483521347 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg2Trace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
