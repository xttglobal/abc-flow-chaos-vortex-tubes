/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState116
import ABCFlow.Leg2Data.Q0TangentState115
import ABCFlow.Leg2Trace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(94311784790541 : ℚ) / 1152921504606846976, (114518371899607 : ℚ) / 1152921504606846976⟩, ⟨(-14809447192229 : ℚ) / 144115188075855872, (-82919389791849 : ℚ) / 1152921504606846976⟩, ⟨(-130370245369309 : ℚ) / 576460752303423488, (-31314113972753 : ℚ) / 144115188075855872⟩], ![⟨(120059523574065 : ℚ) / 288230376151711744, (573752804613493 : ℚ) / 1152921504606846976⟩, ⟨(-204964124963029 : ℚ) / 576460752303423488, (-123901419837069 : ℚ) / 576460752303423488⟩, ⟨(-1067486928961031 : ℚ) / 1152921504606846976, (-1035140929653327 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg2Trace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
