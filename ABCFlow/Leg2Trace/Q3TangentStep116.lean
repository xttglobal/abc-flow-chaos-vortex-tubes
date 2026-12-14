/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState117
import ABCFlow.Leg2Data.Q3TangentState116
import ABCFlow.Leg2Trace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(55825967606531 : ℚ) / 576460752303423488, (134288907559635 : ℚ) / 1152921504606846976⟩, ⟨(-10912361626509 : ℚ) / 144115188075855872, (-792193801493 : ℚ) / 18014398509481984⟩, ⟨(-65045829836635 : ℚ) / 288230376151711744, (-63450946065483 : ℚ) / 288230376151711744⟩], ![⟨(558426371039083 : ℚ) / 1152921504606846976, (166625068703835 : ℚ) / 288230376151711744⟩, ⟨(-278549056800949 : ℚ) / 1152921504606846976, (-107901787783203 : ℚ) / 1152921504606846976⟩, ⟨(-1117575627480757 : ℚ) / 1152921504606846976, (-1059634330825967 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg2Trace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
