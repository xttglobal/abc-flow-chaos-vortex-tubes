/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState38
import ABCFlow.Leg4Data.Q1TangentState37
import ABCFlow.Leg4Trace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(9875258950065 : ℚ) / 576460752303423488, (22926193428829 : ℚ) / 1152921504606846976⟩, ⟨(-11867623026643 : ℚ) / 1152921504606846976, (-2432874516259 : ℚ) / 288230376151711744⟩, ⟨(13796843772643 : ℚ) / 1152921504606846976, (3968681697557 : ℚ) / 288230376151711744⟩], ![⟨(80661314041639 : ℚ) / 1152921504606846976, (24657050476327 : ℚ) / 288230376151711744⟩, ⟨(-393005878431963 : ℚ) / 576460752303423488, (-196035870711439 : ℚ) / 288230376151711744⟩, ⟨(-649297116747113 : ℚ) / 1152921504606846976, (-624642968518057 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg4Trace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
