/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState51
import ABCFlow.Leg2Data.Q0TangentState50
import ABCFlow.Leg2Trace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(169284977515975 : ℚ) / 1152921504606846976, (198222159561299 : ℚ) / 1152921504606846976⟩, ⟨(-76333637737411 : ℚ) / 576460752303423488, (-63781751336313 : ℚ) / 576460752303423488⟩, ⟨(30762208274629 : ℚ) / 288230376151711744, (145497723042497 : ℚ) / 1152921504606846976⟩], ![⟨(965949658281667 : ℚ) / 1152921504606846976, (1139437731471837 : ℚ) / 1152921504606846976⟩, ⟨(-684363792549289 : ℚ) / 576460752303423488, (-617091566727845 : ℚ) / 576460752303423488⟩, ⟨(175981891522233 : ℚ) / 576460752303423488, (524199221272357 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg2Trace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
