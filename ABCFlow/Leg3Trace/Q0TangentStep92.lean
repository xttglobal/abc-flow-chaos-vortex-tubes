/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState93
import ABCFlow.Leg3Data.Q0TangentState92
import ABCFlow.Leg3Trace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-68795003944223 : ℚ) / 576460752303423488, (-26468502085089 : ℚ) / 288230376151711744⟩, ⟨(-870316043632943 : ℚ) / 1152921504606846976, (-783314921628265 : ℚ) / 1152921504606846976⟩, ⟨(-224749979212337 : ℚ) / 288230376151711744, (-814210877042647 : ℚ) / 1152921504606846976⟩], ![⟨(-289942103708223 : ℚ) / 576460752303423488, (-115502303976101 : ℚ) / 288230376151711744⟩, ⟨(-1771887030757011 : ℚ) / 576460752303423488, (-397783948286481 : ℚ) / 144115188075855872⟩, ⟨(-218716408274799 : ℚ) / 72057594037927936, (-784205981975979 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg3Trace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
