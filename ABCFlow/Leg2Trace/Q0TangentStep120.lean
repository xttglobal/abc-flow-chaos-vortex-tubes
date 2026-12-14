/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState121
import ABCFlow.Leg2Data.Q0TangentState120
import ABCFlow.Leg2Trace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(209458796814101 : ℚ) / 1152921504606846976, (249201524951631 : ℚ) / 1152921504606846976⟩, ⟨(14631500506751 : ℚ) / 288230376151711744, (106453646225677 : ℚ) / 1152921504606846976⟩, ⟨(-42108054798225 : ℚ) / 144115188075855872, (-302230656849687 : ℚ) / 1152921504606846976⟩], ![⟨(493346668326565 : ℚ) / 576460752303423488, (1182556071359153 : ℚ) / 1152921504606846976⟩, ⟨(380956905976523 : ℚ) / 1152921504606846976, (609234329092835 : ℚ) / 1152921504606846976⟩, ⟨(-191506504319691 : ℚ) / 144115188075855872, (-334805827662671 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg2Trace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
