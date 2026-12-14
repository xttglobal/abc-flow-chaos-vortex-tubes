/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState43
import ABCFlow.Leg3Data.Q2TangentState42
import ABCFlow.Leg3Trace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(22339839601099 : ℚ) / 576460752303423488, (26104268472899 : ℚ) / 576460752303423488⟩, ⟨(-32757530438263 : ℚ) / 1152921504606846976, (-1695400934081 : ℚ) / 72057594037927936⟩, ⟨(15294801309019 : ℚ) / 576460752303423488, (17933770158083 : ℚ) / 576460752303423488⟩], ![⟨(249895935724435 : ℚ) / 1152921504606846976, (297214986944605 : ℚ) / 1152921504606846976⟩, ⟨(-834592865072453 : ℚ) / 1152921504606846976, (-102496108634053 : ℚ) / 144115188075855872⟩, ⟨(-110253017709217 : ℚ) / 288230376151711744, (-95356576438933 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg3Trace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
