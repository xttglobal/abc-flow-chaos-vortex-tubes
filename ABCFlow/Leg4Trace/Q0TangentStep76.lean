/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState77
import ABCFlow.Leg4Data.Q0TangentState76
import ABCFlow.Leg4Trace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(183574213383023 : ℚ) / 1152921504606846976, (25735193541901 : ℚ) / 144115188075855872⟩, ⟨(-110405014788583 : ℚ) / 576460752303423488, (-25644014802039 : ℚ) / 144115188075855872⟩, ⟨(-2550902116571 : ℚ) / 36028797018963968, (-22185149708077 : ℚ) / 576460752303423488⟩], ![⟨(370076614398069 : ℚ) / 576460752303423488, (109454986861137 : ℚ) / 144115188075855872⟩, ⟨(-1148791488946431 : ℚ) / 1152921504606846976, (-1026972606965589 : ℚ) / 1152921504606846976⟩, ⟨(34463142783441 : ℚ) / 1152921504606846976, (211684425252881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg4Trace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
