/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState62
import ABCFlow.Leg7Data.Q3TangentState61
import ABCFlow.Leg7Trace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(365585475710937 : ℚ) / 576460752303423488, (392704923343765 : ℚ) / 576460752303423488⟩, ⟨(-720552221985561 : ℚ) / 1152921504606846976, (-165489013032121 : ℚ) / 288230376151711744⟩, ⟨(563337460026873 : ℚ) / 1152921504606846976, (605663668349803 : ℚ) / 1152921504606846976⟩], ![⟨(1965389319437923 : ℚ) / 576460752303423488, (132311261273087 : ℚ) / 36028797018963968⟩, ⟨(-4353225827784745 : ℚ) / 1152921504606846976, (-2015188551517839 : ℚ) / 576460752303423488⟩, ⟨(3140724338244299 : ℚ) / 1152921504606846976, (3435343863549605 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg7Trace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
