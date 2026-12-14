/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState78
import ABCFlow.Leg3Data.Q1TangentState77
import ABCFlow.Leg3Trace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(70338547599921 : ℚ) / 576460752303423488, (2422680608435 : ℚ) / 18014398509481984⟩, ⟨(-187770758287247 : ℚ) / 1152921504606846976, (-92058426581261 : ℚ) / 576460752303423488⟩, ⟨(-71147824624913 : ℚ) / 576460752303423488, (-14044187872939 : ℚ) / 144115188075855872⟩], ![⟨(295711185553371 : ℚ) / 576460752303423488, (690659711562313 : ℚ) / 1152921504606846976⟩, ⟨(-1052799528779981 : ℚ) / 1152921504606846976, (-988924890801281 : ℚ) / 1152921504606846976⟩, ⟨(-158235024268099 : ℚ) / 576460752303423488, (-160359072243829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg3Trace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
