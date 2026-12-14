/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState119
import ABCFlow.Leg2Data.Q1TangentState118
import ABCFlow.Leg2Trace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(38425737488749 : ℚ) / 288230376151711744, (91616608789811 : ℚ) / 576460752303423488⟩, ⟨(-9208071686919 : ℚ) / 576460752303423488, (21727315666543 : ℚ) / 1152921504606846976⟩, ⟨(-285246353089003 : ℚ) / 1152921504606846976, (-265657848340747 : ℚ) / 1152921504606846976⟩], ![⟨(184629644092387 : ℚ) / 288230376151711744, (882480435222153 : ℚ) / 1152921504606846976⟩, ⟨(31550603309699 : ℚ) / 1152921504606846976, (109926154800039 : ℚ) / 576460752303423488⟩, ⟨(-1263079020011553 : ℚ) / 1152921504606846976, (-1143044229539957 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg2Trace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
