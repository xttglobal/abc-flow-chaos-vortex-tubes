/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState120
import ABCFlow.Leg4Data.Q2TangentState119
import ABCFlow.Leg4Trace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(38655178897931 : ℚ) / 288230376151711744, (185150138963049 : ℚ) / 1152921504606846976⟩, ⟨(-45294656007539 : ℚ) / 1152921504606846976, (-660877843855 : ℚ) / 576460752303423488⟩, ⟨(-19380029807023 : ℚ) / 72057594037927936, (-292894429177201 : ℚ) / 1152921504606846976⟩], ![⟨(162821797883095 : ℚ) / 288230376151711744, (49039930724757 : ℚ) / 72057594037927936⟩, ⟨(-82685733804357 : ℚ) / 1152921504606846976, (100341908286287 : ℚ) / 1152921504606846976⟩, ⟨(-1199463339492949 : ℚ) / 1152921504606846976, (-1099445390811271 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg4Trace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
