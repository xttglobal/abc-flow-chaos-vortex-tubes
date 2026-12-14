/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState69
import ABCFlow.Leg2Data.Q0TangentState68
import ABCFlow.Leg2Trace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(371106316722947 : ℚ) / 1152921504606846976, (423442448527167 : ℚ) / 1152921504606846976⟩, ⟨(-204491684723871 : ℚ) / 576460752303423488, (-359469585628491 : ℚ) / 1152921504606846976⟩, ⟨(95286780510859 : ℚ) / 576460752303423488, (248286729825049 : ℚ) / 1152921504606846976⟩], ![⟨(2011552617643291 : ℚ) / 1152921504606846976, (1174431172139093 : ℚ) / 576460752303423488⟩, ⟨(-2612347348428281 : ℚ) / 1152921504606846976, (-2276138890642225 : ℚ) / 1152921504606846976⟩, ⟨(1484903447945723 : ℚ) / 1152921504606846976, (1812574478437857 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg2Trace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
