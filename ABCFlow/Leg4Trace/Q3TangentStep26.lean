/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState27
import ABCFlow.Leg4Data.Q3TangentState26
import ABCFlow.Leg4Trace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(1082802412665 : ℚ) / 288230376151711744, (2463625920741 : ℚ) / 576460752303423488⟩, ⟨(-508960164083 : ℚ) / 576460752303423488, (-195930157489 : ℚ) / 288230376151711744⟩, ⟨(482412527043 : ℚ) / 144115188075855872, (2135174687661 : ℚ) / 576460752303423488⟩], ![⟨(-23763316753791 : ℚ) / 1152921504606846976, (-2058188936431 : ℚ) / 144115188075855872⟩, ⟨(-345879478441815 : ℚ) / 576460752303423488, (-41746078298367 : ℚ) / 72057594037927936⟩, ⟨(-648458474482465 : ℚ) / 1152921504606846976, (-626890120585467 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg4Trace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
