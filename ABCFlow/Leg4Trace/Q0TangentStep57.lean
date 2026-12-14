/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState58
import ABCFlow.Leg4Data.Q0TangentState57
import ABCFlow.Leg4Trace.Q0Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(53767344471711 : ℚ) / 144115188075855872, (244545419555365 : ℚ) / 576460752303423488⟩, ⟨(-426499865120917 : ℚ) / 1152921504606846976, (-2882009270995 : ℚ) / 9007199254740992⟩, ⟨(167604897221265 : ℚ) / 576460752303423488, (383404420867807 : ℚ) / 1152921504606846976⟩], ![⟨(288861724002809 : ℚ) / 144115188075855872, (660261120554375 : ℚ) / 288230376151711744⟩, ⟨(-2711214162330953 : ℚ) / 1152921504606846976, (-1197143639064421 : ℚ) / 576460752303423488⟩, ⟨(1713372840063019 : ℚ) / 1152921504606846976, (1013726434830587 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg4Trace.Q0.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
