/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState78
import ABCFlow.Leg7Data.Q3TangentState77
import ABCFlow.Leg7Trace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(49334686626773 : ℚ) / 288230376151711744, (219302710049357 : ℚ) / 1152921504606846976⟩, ⟨(-62095351600807 : ℚ) / 288230376151711744, (-237524435767269 : ℚ) / 1152921504606846976⟩, ⟨(-147437707315881 : ℚ) / 1152921504606846976, (-106637080413325 : ℚ) / 1152921504606846976⟩], ![⟨(755116599363961 : ℚ) / 1152921504606846976, (887661701405557 : ℚ) / 1152921504606846976⟩, ⟨(-1259222984513143 : ℚ) / 1152921504606846976, (-1156958327431629 : ℚ) / 1152921504606846976⟩, ⟨(-206400142933773 : ℚ) / 1152921504606846976, (-16781885397203 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg7Trace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
