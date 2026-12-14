/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState3
import ABCFlow.Leg4Trace.Q3TangentStep1
import ABCFlow.Leg4Trace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-639775934635 : ℚ) / 1152921504606846976, (-611870278665 : ℚ) / 1152921504606846976⟩, ⟨(-1622384306483 : ℚ) / 1152921504606846976, (-386522105383 : ℚ) / 288230376151711744⟩, ⟨(182350696331 : ℚ) / 576460752303423488, (274813753911 : ℚ) / 576460752303423488⟩], ![⟨(-378465099040557 : ℚ) / 1152921504606846976, (-376415383198439 : ℚ) / 1152921504606846976⟩, ⟨(9703743123249 : ℚ) / 288230376151711744, (87355250731187 : ℚ) / 1152921504606846976⟩, ⟨(-19853528046723 : ℚ) / 576460752303423488, (-12766822574623 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg4Trace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
