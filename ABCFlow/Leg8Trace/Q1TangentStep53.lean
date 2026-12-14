/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState54
import ABCFlow.Leg8Data.Q1TangentState53
import ABCFlow.Leg8Trace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(306281309973197 : ℚ) / 1152921504606846976, (355822269983975 : ℚ) / 1152921504606846976⟩, ⟨(-18163315761517 : ℚ) / 72057594037927936, (-122628936315095 : ℚ) / 576460752303423488⟩, ⟨(114309114066861 : ℚ) / 576460752303423488, (133925223193215 : ℚ) / 576460752303423488⟩], ![⟨(194623041264201 : ℚ) / 144115188075855872, (1819548946766961 : ℚ) / 1152921504606846976⟩, ⟨(-1948054445207769 : ℚ) / 1152921504606846976, (-429592068338055 : ℚ) / 288230376151711744⟩, ⟨(925204745482301 : ℚ) / 1152921504606846976, (1175421209013751 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg8Trace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
