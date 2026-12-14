/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState84
import ABCFlow.Leg4Data.Q0TangentState83
import ABCFlow.Leg4Trace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(25591426254313 : ℚ) / 288230376151711744, (57052127671919 : ℚ) / 576460752303423488⟩, ⟨(-276305097497335 : ℚ) / 1152921504606846976, (-125471808647967 : ℚ) / 576460752303423488⟩, ⟨(-38758962419873 : ℚ) / 144115188075855872, (-273398074632483 : ℚ) / 1152921504606846976⟩], ![⟨(151465819443753 : ℚ) / 576460752303423488, (359221915669509 : ℚ) / 1152921504606846976⟩, ⟨(-269423366066903 : ℚ) / 288230376151711744, (-250238675357213 : ℚ) / 288230376151711744⟩, ⟨(-449974788357919 : ℚ) / 576460752303423488, (-755346632072483 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg4Trace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
