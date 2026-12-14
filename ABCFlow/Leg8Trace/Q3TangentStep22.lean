/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState23
import ABCFlow.Leg8Data.Q3TangentState22
import ABCFlow.Leg8Trace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(426601680327 : ℚ) / 144115188075855872, (483138525061 : ℚ) / 144115188075855872⟩, ⟨(-120187673407 : ℚ) / 288230376151711744, (-401854300161 : ℚ) / 1152921504606846976⟩, ⟨(1703184045405 : ℚ) / 576460752303423488, (937370691537 : ℚ) / 288230376151711744⟩], ![⟨(-52715535293529 : ℚ) / 1152921504606846976, (-21484531721821 : ℚ) / 576460752303423488⟩, ⟨(-298907681501783 : ℚ) / 576460752303423488, (-570008511013453 : ℚ) / 1152921504606846976⟩, ⟨(-69990023938075 : ℚ) / 144115188075855872, (-33343027752331 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg8Trace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
