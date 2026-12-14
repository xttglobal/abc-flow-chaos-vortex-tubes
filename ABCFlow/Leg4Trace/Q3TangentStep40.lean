/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState41
import ABCFlow.Leg4Data.Q3TangentState40
import ABCFlow.Leg4Trace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(30958060011703 : ℚ) / 1152921504606846976, (36091860780235 : ℚ) / 1152921504606846976⟩, ⟨(-21125997480037 : ℚ) / 1152921504606846976, (-17445693796099 : ℚ) / 1152921504606846976⟩, ⟨(10617652054691 : ℚ) / 576460752303423488, (24741101656327 : ℚ) / 1152921504606846976⟩], ![⟨(143203554062071 : ℚ) / 1152921504606846976, (85868969336081 : ℚ) / 576460752303423488⟩, ⟨(-98235242648143 : ℚ) / 144115188075855872, (-391994282060241 : ℚ) / 576460752303423488⟩, ⟨(-561718255027737 : ℚ) / 1152921504606846976, (-260405851429361 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg4Trace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
