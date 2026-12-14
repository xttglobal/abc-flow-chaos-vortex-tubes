/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState66
import ABCFlow.Leg6Data.Q2TangentState65
import ABCFlow.Leg6Trace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(-64928179531725 : ℚ) / 576460752303423488, (-61892435036531 : ℚ) / 576460752303423488⟩, ⟨(-39730594659329 : ℚ) / 288230376151711744, (-153833514875137 : ℚ) / 1152921504606846976⟩, ⟨(115227865099935 : ℚ) / 1152921504606846976, (117855597660631 : ℚ) / 1152921504606846976⟩], ![⟨(-143224092749237 : ℚ) / 144115188075855872, (-1083536184118147 : ℚ) / 1152921504606846976⟩, ⟨(-1605937737880947 : ℚ) / 1152921504606846976, (-1544193654456249 : ℚ) / 1152921504606846976⟩, ⟨(35345404754563 : ℚ) / 36028797018963968, (73469041881583 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg6Trace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
