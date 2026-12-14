/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState181
import ABCFlow.Leg6Data.Q2TangentState180
import ABCFlow.Leg6Trace.Q2Step180

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step180 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step180
  inputBox := box180
  outputBox := box181
  tubeBox := ![![⟨(-321442619569209 : ℚ) / 1152921504606846976, (-64580291150329 : ℚ) / 288230376151711744⟩, ⟨(-3730606156303 : ℚ) / 72057594037927936, (887147784241 : ℚ) / 72057594037927936⟩, ⟨(104595668595403 : ℚ) / 288230376151711744, (234024590726815 : ℚ) / 576460752303423488⟩], ![⟨(872484286695727 : ℚ) / 1152921504606846976, (552883909866371 : ℚ) / 576460752303423488⟩, ⟨(35863239762433 : ℚ) / 576460752303423488, (324878779529411 : ℚ) / 1152921504606846976⟩, ⟨(-695112806129701 : ℚ) / 576460752303423488, (-582356540089761 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step180_accepted : step180.check = true := by
  apply step180.check_of_parts ABCFlow.Leg6Trace.Q2.step180_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
