/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState65
import ABCFlow.Leg4Data.Q0TangentState64
import ABCFlow.Leg4Trace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(652390919830099 : ℚ) / 1152921504606846976, (340719641631025 : ℚ) / 576460752303423488⟩, ⟨(-321854864777239 : ℚ) / 576460752303423488, (-621798848694253 : ℚ) / 1152921504606846976⟩, ⟨(124208404474007 : ℚ) / 288230376151711744, (264169375639779 : ℚ) / 576460752303423488⟩], ![⟨(1739733872328687 : ℚ) / 576460752303423488, (3664526305683653 : ℚ) / 1152921504606846976⟩, ⟨(-3841605267491907 : ℚ) / 1152921504606846976, (-1843162945429843 : ℚ) / 576460752303423488⟩, ⟨(2936745639708661 : ℚ) / 1152921504606846976, (1542649703155669 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg4Trace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
