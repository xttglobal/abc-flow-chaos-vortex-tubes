/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState94
import ABCFlow.Leg4Data.Q3TangentState93
import ABCFlow.Leg4Trace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-15856202592175 : ℚ) / 144115188075855872, (-45933569802247 : ℚ) / 576460752303423488⟩, ⟨(-932085687836613 : ℚ) / 1152921504606846976, (-207883282544707 : ℚ) / 288230376151711744⟩, ⟨(-241034423333625 : ℚ) / 288230376151711744, (-867021182713261 : ℚ) / 1152921504606846976⟩], ![⟨(-59018063684253 : ℚ) / 144115188075855872, (-179587592263569 : ℚ) / 576460752303423488⟩, ⟨(-3281833691155297 : ℚ) / 1152921504606846976, (-182321180384299 : ℚ) / 72057594037927936⟩, ⟨(-405779241335313 : ℚ) / 144115188075855872, (-2884163977344995 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg4Trace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
