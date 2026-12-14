/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState39
import ABCFlow.Leg4Data.Q2TangentState38
import ABCFlow.Leg4Trace.Q2Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(22905503511757 : ℚ) / 1152921504606846976, (26629153243859 : ℚ) / 1152921504606846976⟩, ⟨(-7205589174335 : ℚ) / 576460752303423488, (-5925020897573 : ℚ) / 576460752303423488⟩, ⟨(991205104575 : ℚ) / 72057594037927936, (18327908598947 : ℚ) / 1152921504606846976⟩], ![⟨(98547956474891 : ℚ) / 1152921504606846976, (119449585871567 : ℚ) / 1152921504606846976⟩, ⟨(-392986357851127 : ℚ) / 576460752303423488, (-783756258342489 : ℚ) / 1152921504606846976⟩, ⟨(-625516581348427 : ℚ) / 1152921504606846976, (-595670205882431 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg4Trace.Q2.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
