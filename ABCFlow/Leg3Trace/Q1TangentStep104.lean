/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState105
import ABCFlow.Leg3Data.Q1TangentState104
import ABCFlow.Leg3Trace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-27595903121889 : ℚ) / 288230376151711744, (-83643138579517 : ℚ) / 1152921504606846976⟩, ⟨(-633109389065009 : ℚ) / 1152921504606846976, (-274647075404667 : ℚ) / 576460752303423488⟩, ⟨(-343812976577349 : ℚ) / 576460752303423488, (-300429625369603 : ℚ) / 576460752303423488⟩], ![⟨(-338693228237643 : ℚ) / 1152921504606846976, (-111428847003253 : ℚ) / 576460752303423488⟩, ⟨(-2587583399991753 : ℚ) / 1152921504606846976, (-2235184015782873 : ℚ) / 1152921504606846976⟩, ⟨(-2719174410050417 : ℚ) / 1152921504606846976, (-590461340588957 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg3Trace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
