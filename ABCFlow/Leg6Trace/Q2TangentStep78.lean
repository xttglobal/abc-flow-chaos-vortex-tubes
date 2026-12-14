/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState79
import ABCFlow.Leg6Data.Q2TangentState78
import ABCFlow.Leg6Trace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(-32812773348639 : ℚ) / 1152921504606846976, (-27626822159103 : ℚ) / 1152921504606846976⟩, ⟨(-8272049910633 : ℚ) / 144115188075855872, (-31300426413185 : ℚ) / 576460752303423488⟩, ⟨(-2509829095097 : ℚ) / 144115188075855872, (-12247780019707 : ℚ) / 1152921504606846976⟩], ![⟨(-122522809902587 : ℚ) / 576460752303423488, (-48629528140475 : ℚ) / 288230376151711744⟩, ⟨(-847237352485013 : ℚ) / 1152921504606846976, (-825798972137001 : ℚ) / 1152921504606846976⟩, ⟨(-367886334881139 : ℚ) / 1152921504606846976, (-69802020985869 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg6Trace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
