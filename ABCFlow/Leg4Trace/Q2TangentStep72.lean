/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState73
import ABCFlow.Leg4Data.Q2TangentState72
import ABCFlow.Leg4Trace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(278602738065167 : ℚ) / 1152921504606846976, (321095820790385 : ℚ) / 1152921504606846976⟩, ⟨(-316457769034329 : ℚ) / 1152921504606846976, (-276585398962489 : ℚ) / 1152921504606846976⟩, ⟨(71477852880227 : ℚ) / 1152921504606846976, (15486153528519 : ℚ) / 144115188075855872⟩], ![⟨(655278240916965 : ℚ) / 576460752303423488, (1564817032956159 : ℚ) / 1152921504606846976⟩, ⟨(-1810360149364969 : ℚ) / 1152921504606846976, (-1553660466632369 : ℚ) / 1152921504606846976⟩, ⟨(193488487174307 : ℚ) / 288230376151711744, (1046241213924573 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg4Trace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
