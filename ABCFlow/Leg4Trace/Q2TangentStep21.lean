/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState22
import ABCFlow.Leg4Data.Q2TangentState21
import ABCFlow.Leg4Trace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(1156745621101 : ℚ) / 576460752303423488, (2621570455157 : ℚ) / 1152921504606846976⟩, ⟨(-313693160591 : ℚ) / 1152921504606846976, (-140394168385 : ℚ) / 576460752303423488⟩, ⟨(2375235817551 : ℚ) / 1152921504606846976, (2612134131005 : ℚ) / 1152921504606846976⟩], ![⟨(-16214618064485 : ℚ) / 288230376151711744, (-6813566601611 : ℚ) / 144115188075855872⟩, ⟨(-71049135105087 : ℚ) / 144115188075855872, (-270355096539865 : ℚ) / 576460752303423488⟩, ⟨(-66816681520627 : ℚ) / 144115188075855872, (-253814504359749 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg4Trace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
