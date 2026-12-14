/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState20
import ABCFlow.Leg2Data.Q0TangentState19
import ABCFlow.Leg2Trace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(512166631807 : ℚ) / 288230376151711744, (582514047661 : ℚ) / 288230376151711744⟩, ⟨(-83351710121 : ℚ) / 288230376151711744, (-292773015977 : ℚ) / 1152921504606846976⟩, ⟨(70662988849 : ℚ) / 36028797018963968, (1239107672195 : ℚ) / 576460752303423488⟩], ![⟨(-2659341172931 : ℚ) / 36028797018963968, (-72145541864139 : ℚ) / 1152921504606846976⟩, ⟨(-256793190061043 : ℚ) / 576460752303423488, (-121470483852071 : ℚ) / 288230376151711744⟩, ⟨(-119800462726049 : ℚ) / 288230376151711744, (-112999659733783 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg2Trace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
