/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState71
import ABCFlow.Leg8Data.Q2TangentState70
import ABCFlow.Leg8Trace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(170429142221015 : ℚ) / 576460752303423488, (49025847098593 : ℚ) / 144115188075855872⟩, ⟨(-95338417754041 : ℚ) / 288230376151711744, (-332695006445825 : ℚ) / 1152921504606846976⟩, ⟨(111968986134513 : ℚ) / 1152921504606846976, (86463019040959 : ℚ) / 576460752303423488⟩], ![⟨(778041431789619 : ℚ) / 576460752303423488, (1847822745375367 : ℚ) / 1152921504606846976⟩, ⟨(-2113175985764775 : ℚ) / 1152921504606846976, (-227322456436015 : ℚ) / 144115188075855872⟩, ⟨(977860797154449 : ℚ) / 1152921504606846976, (640361322467527 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg8Trace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
