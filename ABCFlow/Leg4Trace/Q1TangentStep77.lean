/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState78
import ABCFlow.Leg4Data.Q1TangentState77
import ABCFlow.Leg4Trace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(84423616595271 : ℚ) / 576460752303423488, (11734421997705 : ℚ) / 72057594037927936⟩, ⟨(-211220058422987 : ℚ) / 1152921504606846976, (-50194848069227 : ℚ) / 288230376151711744⟩, ⟨(-14223681558333 : ℚ) / 144115188075855872, (-9853156207989 : ℚ) / 144115188075855872⟩], ![⟨(655547604999825 : ℚ) / 1152921504606846976, (771061167000233 : ℚ) / 1152921504606846976⟩, ⟨(-1066404934513575 : ℚ) / 1152921504606846976, (-971586468926659 : ℚ) / 1152921504606846976⟩, ⟨(-111727220144241 : ℚ) / 1152921504606846976, (12801658317015 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg4Trace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
