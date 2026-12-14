/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState114
import ABCFlow.Leg8Data.Q2TangentState113
import ABCFlow.Leg8Trace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(70449792628377 : ℚ) / 1152921504606846976, (45225719763643 : ℚ) / 576460752303423488⟩, ⟨(-108766193151611 : ℚ) / 576460752303423488, (-173947604771387 : ℚ) / 1152921504606846976⟩, ⟨(-326961877785829 : ℚ) / 1152921504606846976, (-301160240791073 : ℚ) / 1152921504606846976⟩], ![⟨(352191779474417 : ℚ) / 1152921504606846976, (214583167396947 : ℚ) / 576460752303423488⟩, ⟨(-180160805629491 : ℚ) / 288230376151711744, (-553262607770241 : ℚ) / 1152921504606846976⟩, ⟨(-142745797994635 : ℚ) / 144115188075855872, (-1058534900913917 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg8Trace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
