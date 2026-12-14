/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState5
import ABCFlow.Leg4Data.Q0TangentState4
import ABCFlow.Leg4Trace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-569078695135 : ℚ) / 1152921504606846976, (-252154710601 : ℚ) / 576460752303423488⟩, ⟨(-826138924843 : ℚ) / 576460752303423488, (-405463970015 : ℚ) / 288230376151711744⟩, ⟨(42385642477 : ℚ) / 72057594037927936, (6482199799 : ℚ) / 9007199254740992⟩], ![⟨(-93289457046151 : ℚ) / 288230376151711744, (-91149433926795 : ℚ) / 288230376151711744⟩, ⟨(-56066094454557 : ℚ) / 1152921504606846976, (-7845803434919 : ℚ) / 1152921504606846976⟩, ⟨(-74568723446013 : ℚ) / 1152921504606846976, (-27860855456429 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg4Trace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
