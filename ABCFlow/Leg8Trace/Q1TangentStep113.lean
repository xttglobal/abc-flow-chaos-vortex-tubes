/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState114
import ABCFlow.Leg8Data.Q1TangentState113
import ABCFlow.Leg8Trace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(35274633099639 : ℚ) / 576460752303423488, (2829197555769 : ℚ) / 36028797018963968⟩, ⟨(-54238993676579 : ℚ) / 288230376151711744, (-173443490447053 : ℚ) / 1152921504606846976⟩, ⟨(-40810791834369 : ℚ) / 144115188075855872, (-150392379680209 : ℚ) / 576460752303423488⟩], ![⟨(175744845198501 : ℚ) / 576460752303423488, (428147304038373 : ℚ) / 1152921504606846976⟩, ⟨(-357793284133041 : ℚ) / 576460752303423488, (-274531838912529 : ℚ) / 576460752303423488⟩, ⟨(-1136039997762389 : ℚ) / 1152921504606846976, (-1053332653967195 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg8Trace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
