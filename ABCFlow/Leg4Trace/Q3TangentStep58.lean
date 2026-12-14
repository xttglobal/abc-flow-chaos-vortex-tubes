/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState59
import ABCFlow.Leg4Data.Q3TangentState58
import ABCFlow.Leg4Trace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(243757017841025 : ℚ) / 576460752303423488, (547105378251285 : ℚ) / 1152921504606846976⟩, ⟨(-484561905150367 : ℚ) / 1152921504606846976, (-424894165116865 : ℚ) / 1152921504606846976⟩, ⟨(190990181575281 : ℚ) / 576460752303423488, (430676363021869 : ℚ) / 1152921504606846976⟩], ![⟨(331176228432803 : ℚ) / 144115188075855872, (2986804350398337 : ℚ) / 1152921504606846976⟩, ⟨(-3050919615822707 : ℚ) / 1152921504606846976, (-2717959404551153 : ℚ) / 1152921504606846976⟩, ⟨(508081551613881 : ℚ) / 288230376151711744, (1176999245627885 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg4Trace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
