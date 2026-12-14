/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState22
import ABCFlow.Leg6Data.Q0TangentState21
import ABCFlow.Leg6Trace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(-4142051501887 : ℚ) / 288230376151711744, (-3877781238195 : ℚ) / 288230376151711744⟩, ⟨(-14323755928421 : ℚ) / 576460752303423488, (-26808948166813 : ℚ) / 1152921504606846976⟩, ⟨(-3395545349889 : ℚ) / 576460752303423488, (-5164807798525 : ℚ) / 1152921504606846976⟩], ![⟨(-228837252359477 : ℚ) / 1152921504606846976, (-103663906304007 : ℚ) / 576460752303423488⟩, ⟨(474997185231373 : ℚ) / 1152921504606846976, (544332454604703 : ℚ) / 1152921504606846976⟩, ⟨(631649802973865 : ℚ) / 1152921504606846976, (715327525408253 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg6Trace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
