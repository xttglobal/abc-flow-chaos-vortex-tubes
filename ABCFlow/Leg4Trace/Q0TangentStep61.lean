/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState62
import ABCFlow.Leg4Data.Q0TangentState61
import ABCFlow.Leg4Trace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(636264019196909 : ℚ) / 1152921504606846976, (683675201934057 : ℚ) / 1152921504606846976⟩, ⟨(-157906632411069 : ℚ) / 288230376151711744, (-580532658128903 : ℚ) / 1152921504606846976⟩, ⟨(250779869352323 : ℚ) / 576460752303423488, (539553226185701 : ℚ) / 1152921504606846976⟩], ![⟨(857964732148619 : ℚ) / 288230376151711744, (3699032038710085 : ℚ) / 1152921504606846976⟩, ⟨(-3811724861969245 : ℚ) / 1152921504606846976, (-882112490339647 : ℚ) / 288230376151711744⟩, ⟨(2807266290452767 : ℚ) / 1152921504606846976, (767500074303555 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg4Trace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
