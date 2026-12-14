/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState44
import ABCFlow.Leg4Data.Q0TangentState43
import ABCFlow.Leg4Trace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(24613731917181 : ℚ) / 576460752303423488, (14398429560517 : ℚ) / 288230376151711744⟩, ⟨(-37187488255863 : ℚ) / 1152921504606846976, (-30832452095437 : ℚ) / 1152921504606846976⟩, ⟨(33932029727155 : ℚ) / 1152921504606846976, (4990472885243 : ℚ) / 144115188075855872⟩], ![⟨(119990812375379 : ℚ) / 576460752303423488, (285778187948079 : ℚ) / 1152921504606846976⟩, ⟨(-201104104083009 : ℚ) / 288230376151711744, (-395820029884861 : ℚ) / 576460752303423488⟩, ⟨(-105292299837189 : ℚ) / 288230376151711744, (-45124437343559 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg4Trace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
