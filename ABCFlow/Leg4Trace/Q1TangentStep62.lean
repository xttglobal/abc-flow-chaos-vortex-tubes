/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState63
import ABCFlow.Leg4Data.Q1TangentState62
import ABCFlow.Leg4Trace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(665220946089225 : ℚ) / 1152921504606846976, (349216375873839 : ℚ) / 576460752303423488⟩, ⟨(-163285450520285 : ℚ) / 288230376151711744, (-307256635490707 : ℚ) / 576460752303423488⟩, ⟨(523000832510863 : ℚ) / 1152921504606846976, (274220033602419 : ℚ) / 576460752303423488⟩], ![⟨(1797804244942601 : ℚ) / 576460752303423488, (3783227792107041 : ℚ) / 1152921504606846976⟩, ⟨(-3926946316360655 : ℚ) / 1152921504606846976, (-1857166191629333 : ℚ) / 576460752303423488⟩, ⟨(2977040834441793 : ℚ) / 1152921504606846976, (3169736255078691 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg4Trace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
