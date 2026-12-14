/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState8
import ABCFlow.Leg4Data.Q0TangentState7
import ABCFlow.Leg4Trace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-301267214435 : ℚ) / 1152921504606846976, (-81861917813 : ℚ) / 576460752303423488⟩, ⟨(-757029779375 : ℚ) / 576460752303423488, (-350966190353 : ℚ) / 288230376151711744⟩, ⟨(972969164525 : ℚ) / 1152921504606846976, (65241681267 : ℚ) / 72057594037927936⟩], ![⟨(-333264739154719 : ℚ) / 1152921504606846976, (-155420763991267 : ℚ) / 576460752303423488⟩, ⟨(-177522304363603 : ℚ) / 1152921504606846976, (-17147838732977 : ℚ) / 144115188075855872⟩, ⟨(-147261080947777 : ℚ) / 1152921504606846976, (-120439564836933 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg4Trace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
