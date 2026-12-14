/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState87
import ABCFlow.Leg2Data.Q0TangentState86
import ABCFlow.Leg2Trace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(24188576926343 : ℚ) / 1152921504606846976, (11335075929571 : ℚ) / 288230376151711744⟩, ⟨(-56784349979447 : ℚ) / 144115188075855872, (-49839356992785 : ℚ) / 144115188075855872⟩, ⟨(-251103820324209 : ℚ) / 576460752303423488, (-223590397602067 : ℚ) / 576460752303423488⟩], ![⟨(7503144840405 : ℚ) / 576460752303423488, (48461399499081 : ℚ) / 576460752303423488⟩, ⟨(-912551059043683 : ℚ) / 576460752303423488, (-1613316474080775 : ℚ) / 1152921504606846976⟩, ⟨(-27804771738047 : ℚ) / 18014398509481984, (-1552931785996323 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg2Trace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
