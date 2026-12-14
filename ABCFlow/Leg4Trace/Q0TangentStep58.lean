/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState59
import ABCFlow.Leg4Data.Q0TangentState58
import ABCFlow.Leg4Trace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(487738111572691 : ℚ) / 1152921504606846976, (547134970312105 : ℚ) / 1152921504606846976⟩, ⟨(-60597317714679 : ℚ) / 144115188075855872, (-106315836930971 : ℚ) / 288230376151711744⟩, ⟨(382205226979615 : ℚ) / 1152921504606846976, (215369264817091 : ℚ) / 576460752303423488⟩], ![⟨(1312939297976493 : ℚ) / 576460752303423488, (369893604152715 : ℚ) / 144115188075855872⟩, ⟨(-3026542750888489 : ℚ) / 1152921504606846976, (-2697441434893639 : ℚ) / 1152921504606846976⟩, ⟨(1007738256842739 : ℚ) / 576460752303423488, (583428099439975 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg4Trace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
