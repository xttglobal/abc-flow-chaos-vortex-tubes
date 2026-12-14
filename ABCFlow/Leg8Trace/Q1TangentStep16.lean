/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState17
import ABCFlow.Leg8Data.Q1TangentState16
import ABCFlow.Leg8Trace.Q1Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1530165555505 : ℚ) / 1152921504606846976, (1779660164427 : ℚ) / 1152921504606846976⟩, ⟨(-146947271563 : ℚ) / 288230376151711744, (-237768573773 : ℚ) / 576460752303423488⟩, ⟨(1997072975991 : ℚ) / 1152921504606846976, (1082673754367 : ℚ) / 576460752303423488⟩], ![⟨(-64224418361711 : ℚ) / 576460752303423488, (-110670320294647 : ℚ) / 1152921504606846976⟩, ⟨(-53978528214765 : ℚ) / 144115188075855872, (-404565133847639 : ℚ) / 1152921504606846976⟩, ⟨(-24960366541741 : ℚ) / 72057594037927936, (-371784196693403 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg8Trace.Q1.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
