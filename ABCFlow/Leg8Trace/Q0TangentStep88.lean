/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState89
import ABCFlow.Leg8Data.Q0TangentState88
import ABCFlow.Leg8Trace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-13386371321387 : ℚ) / 576460752303423488, (523322613911 : ℚ) / 144115188075855872⟩, ⟨(-671661416776241 : ℚ) / 1152921504606846976, (-588741434853175 : ℚ) / 1152921504606846976⟩, ⟨(-720986901143457 : ℚ) / 1152921504606846976, (-641924503599405 : ℚ) / 1152921504606846976⟩], ![⟨(-160009396210849 : ℚ) / 1152921504606846976, (-15164166567939 : ℚ) / 288230376151711744⟩, ⟨(-1163648011831763 : ℚ) / 576460752303423488, (-2045299649466699 : ℚ) / 1152921504606846976⟩, ⟨(-71477895857791 : ℚ) / 36028797018963968, (-2004222394364713 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg8Trace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
