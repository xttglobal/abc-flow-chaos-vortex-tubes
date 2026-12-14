/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState41
import ABCFlow.Leg3Data.Q0TangentState40
import ABCFlow.Leg3Trace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(32902304404019 : ℚ) / 1152921504606846976, (38355754020829 : ℚ) / 1152921504606846976⟩, ⟨(-22499363816975 : ℚ) / 1152921504606846976, (-18576591957501 : ℚ) / 1152921504606846976⟩, ⟨(11261983658217 : ℚ) / 576460752303423488, (204938407851 : ℚ) / 9007199254740992⟩], ![⟨(87894034844873 : ℚ) / 576460752303423488, (209993667441635 : ℚ) / 1152921504606846976⟩, ⟨(-6331540254599 : ℚ) / 9007199254740992, (-804121574274233 : ℚ) / 1152921504606846976⟩, ⟨(-268383558318783 : ℚ) / 576460752303423488, (-491584288062711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg3Trace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
