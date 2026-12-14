/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState64
import ABCFlow.Leg4Data.Q0TangentState63
import ABCFlow.Leg4Trace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(676578433935649 : ℚ) / 1152921504606846976, (345394158616417 : ℚ) / 576460752303423488⟩, ⟨(-653028560767497 : ℚ) / 1152921504606846976, (-632152334991215 : ℚ) / 1152921504606846976⟩, ⟨(526176230488327 : ℚ) / 1152921504606846976, (269714549328569 : ℚ) / 576460752303423488⟩], ![⟨(1818814323043759 : ℚ) / 576460752303423488, (3717244715990479 : ℚ) / 1152921504606846976⟩, ⟨(-3895177237737303 : ℚ) / 1152921504606846976, (-1892574810999197 : ℚ) / 576460752303423488⟩, ⟨(759945657729173 : ℚ) / 288230376151711744, (391910933306157 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg4Trace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
