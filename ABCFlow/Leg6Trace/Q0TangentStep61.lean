/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState62
import ABCFlow.Leg6Data.Q0TangentState61
import ABCFlow.Leg6Trace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(-100126893565041 : ℚ) / 1152921504606846976, (-87249026709381 : ℚ) / 1152921504606846976⟩, ⟨(-132261154862043 : ℚ) / 1152921504606846976, (-29765707603967 : ℚ) / 288230376151711744⟩, ⟨(94359093482221 : ℚ) / 1152921504606846976, (104341550830089 : ℚ) / 1152921504606846976⟩], ![⟨(-425220747182721 : ℚ) / 576460752303423488, (-725290012487603 : ℚ) / 1152921504606846976⟩, ⟨(-1302937724957003 : ℚ) / 1152921504606846976, (-1163265450292567 : ℚ) / 1152921504606846976⟩, ⟨(252035713589731 : ℚ) / 288230376151711744, (545811389934409 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg6Trace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
