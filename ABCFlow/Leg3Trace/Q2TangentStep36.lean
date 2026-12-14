/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState37
import ABCFlow.Leg3Data.Q2TangentState36
import ABCFlow.Leg3Trace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(18095684721949 : ℚ) / 1152921504606846976, (20969306096435 : ℚ) / 1152921504606846976⟩, ⟨(-5167393370377 : ℚ) / 576460752303423488, (-8444431588509 : ℚ) / 1152921504606846976⟩, ⟨(6389929342587 : ℚ) / 576460752303423488, (14631889259303 : ℚ) / 1152921504606846976⟩], ![⟨(83711164048263 : ℚ) / 1152921504606846976, (51178617686483 : ℚ) / 576460752303423488⟩, ⟨(-799853863024721 : ℚ) / 1152921504606846976, (-99448902350347 : ℚ) / 144115188075855872⟩, ⟨(-328171296563039 : ℚ) / 576460752303423488, (-634573332287225 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg3Trace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
