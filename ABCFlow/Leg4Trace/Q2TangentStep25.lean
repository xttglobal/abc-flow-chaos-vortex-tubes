/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState26
import ABCFlow.Leg4Data.Q2TangentState25
import ABCFlow.Leg4Trace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(3814989175875 : ℚ) / 1152921504606846976, (1083337796081 : ℚ) / 288230376151711744⟩, ⟨(-784791702677 : ℚ) / 1152921504606846976, (-302212947321 : ℚ) / 576460752303423488⟩, ⟨(1747335471121 : ℚ) / 576460752303423488, (3860977835013 : ℚ) / 1152921504606846976⟩], ![⟨(-15553098080513 : ℚ) / 576460752303423488, (-23509629449303 : ℚ) / 1152921504606846976⟩, ⟨(-669533738334989 : ℚ) / 1152921504606846976, (-644433107436845 : ℚ) / 1152921504606846976⟩, ⟨(-628938718421389 : ℚ) / 1152921504606846976, (-605691400264845 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg4Trace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
