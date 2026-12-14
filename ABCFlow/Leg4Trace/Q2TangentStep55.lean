/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState56
import ABCFlow.Leg4Data.Q2TangentState55
import ABCFlow.Leg4Trace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(324649093806657 : ℚ) / 1152921504606846976, (187809271880923 : ℚ) / 576460752303423488⟩, ⟨(-316536750921127 : ℚ) / 1152921504606846976, (-268773984387923 : ℚ) / 1152921504606846976⟩, ⟨(62342491561737 : ℚ) / 288230376151711744, (145402580255737 : ℚ) / 576460752303423488⟩], ![⟨(436259758049315 : ℚ) / 288230376151711744, (2031100886405737 : ℚ) / 1152921504606846976⟩, ⟨(-133176194412237 : ℚ) / 72057594037927936, (-116959611412977 : ℚ) / 72057594037927936⟩, ⟨(1166334219627757 : ℚ) / 1152921504606846976, (1439690517844455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg4Trace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
