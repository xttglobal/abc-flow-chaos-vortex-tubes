/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState34
import ABCFlow.Leg8Data.Q2TangentState33
import ABCFlow.Leg8Trace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(14384100948291 : ℚ) / 1152921504606846976, (16576472342537 : ℚ) / 1152921504606846976⟩, ⟨(-6794429503639 : ℚ) / 1152921504606846976, (-5476617112899 : ℚ) / 1152921504606846976⟩, ⟨(10708560517967 : ℚ) / 1152921504606846976, (12093932358705 : ℚ) / 1152921504606846976⟩], ![⟨(42731865362703 : ℚ) / 1152921504606846976, (13835648497381 : ℚ) / 288230376151711744⟩, ⟨(-99560003199377 : ℚ) / 144115188075855872, (-196550150760409 : ℚ) / 288230376151711744⟩, ⟨(-695565992423977 : ℚ) / 1152921504606846976, (-86136368676435 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg8Trace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
