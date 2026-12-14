/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState26
import ABCFlow.Leg4Data.Q1TangentState25
import ABCFlow.Leg4Trace.Q1Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(3815806413231 : ℚ) / 1152921504606846976, (4334350936245 : ℚ) / 1152921504606846976⟩, ⟨(-785274092303 : ℚ) / 1152921504606846976, (-604753441899 : ℚ) / 1152921504606846976⟩, ⟨(1747681273641 : ℚ) / 576460752303423488, (3861771623161 : ℚ) / 1152921504606846976⟩], ![⟨(-15586204484755 : ℚ) / 576460752303423488, (-11791242137361 : ℚ) / 576460752303423488⟩, ⟨(-669270152254647 : ℚ) / 1152921504606846976, (-644200900771469 : ℚ) / 1152921504606846976⟩, ⟨(-78590350293143 : ℚ) / 144115188075855872, (-605497359112991 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg4Trace.Q1.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
