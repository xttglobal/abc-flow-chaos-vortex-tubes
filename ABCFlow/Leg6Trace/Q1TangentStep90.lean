/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState91
import ABCFlow.Leg6Data.Q1TangentState90
import ABCFlow.Leg6Trace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-17067673755581 : ℚ) / 1152921504606846976, (-15898254527943 : ℚ) / 1152921504606846976⟩, ⟨(-60520004745579 : ℚ) / 1152921504606846976, (-30065596759917 : ℚ) / 576460752303423488⟩, ⟨(-35324034455349 : ℚ) / 576460752303423488, (-33855760421643 : ℚ) / 576460752303423488⟩], ![⟨(15782224774561 : ℚ) / 1152921504606846976, (6870570083887 : ℚ) / 288230376151711744⟩, ⟨(-1019102352845027 : ℚ) / 1152921504606846976, (-997512658881415 : ℚ) / 1152921504606846976⟩, ⟨(-115692770879179 : ℚ) / 144115188075855872, (-449487706757513 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg6Trace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
