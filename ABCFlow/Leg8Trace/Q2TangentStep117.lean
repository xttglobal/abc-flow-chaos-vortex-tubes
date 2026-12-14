/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState118
import ABCFlow.Leg8Data.Q2TangentState117
import ABCFlow.Leg8Trace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(148771486760161 : ℚ) / 1152921504606846976, (44635674236171 : ℚ) / 288230376151711744⟩, ⟨(-8230926607237 : ℚ) / 144115188075855872, (-10833053847641 : ℚ) / 576460752303423488⟩, ⟨(-309340821155519 : ℚ) / 1152921504606846976, (-294820614737299 : ℚ) / 1152921504606846976⟩], ![⟨(639074558902357 : ℚ) / 1152921504606846976, (765814483660183 : ℚ) / 1152921504606846976⟩, ⟨(-145930254644543 : ℚ) / 1152921504606846976, (36136938846567 : ℚ) / 1152921504606846976⟩, ⟨(-1182443377998137 : ℚ) / 1152921504606846976, (-1094144720604203 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg8Trace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
