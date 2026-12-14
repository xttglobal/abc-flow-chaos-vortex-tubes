/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState63
import ABCFlow.Leg6Data.Q0TangentState62
import ABCFlow.Leg6Trace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(-111878742067729 : ℚ) / 1152921504606846976, (-1548088246447 : ℚ) / 18014398509481984⟩, ⟨(-143759749505837 : ℚ) / 1152921504606846976, (-65447573686833 : ℚ) / 576460752303423488⟩, ⟨(51416624881185 : ℚ) / 576460752303423488, (112230295102523 : ℚ) / 1152921504606846976⟩], ![⟨(-963999161140439 : ℚ) / 1152921504606846976, (-839152222450475 : ℚ) / 1152921504606846976⟩, ⟨(-178057532085855 : ℚ) / 144115188075855872, (-1287971596231789 : ℚ) / 1152921504606846976⟩, ⟨(537424875525561 : ℚ) / 576460752303423488, (18001898182589 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg6Trace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
