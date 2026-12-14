/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState92
import ABCFlow.Leg2Data.Q3TangentState91
import ABCFlow.Leg2Trace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-29507679687121 : ℚ) / 288230376151711744, (-84338125781563 : ℚ) / 1152921504606846976⟩, ⟨(-843104177565195 : ℚ) / 1152921504606846976, (-375747267599189 : ℚ) / 576460752303423488⟩, ⟨(-875174455747103 : ℚ) / 1152921504606846976, (-786791188013673 : ℚ) / 1152921504606846976⟩], ![⟨(-123726746033501 : ℚ) / 288230376151711744, (-375425492570117 : ℚ) / 1152921504606846976⟩, ⟨(-3312668951135405 : ℚ) / 1152921504606846976, (-1474109433729443 : ℚ) / 576460752303423488⟩, ⟨(-3266474548268635 : ℚ) / 1152921504606846976, (-2904101687236941 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg2Trace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
