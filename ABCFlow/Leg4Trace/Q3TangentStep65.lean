/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState66
import ABCFlow.Leg4Data.Q3TangentState65
import ABCFlow.Leg4Trace.Q3Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(614306349785673 : ℚ) / 1152921504606846976, (20577683584373 : ℚ) / 36028797018963968⟩, ⟨(-627389484043999 : ℚ) / 1152921504606846976, (-589484808590413 : ℚ) / 1152921504606846976⟩, ⟨(455875273426255 : ℚ) / 1152921504606846976, (502146222786539 : ℚ) / 1152921504606846976⟩], ![⟨(3285403236506695 : ℚ) / 1152921504606846976, (3557462265291177 : ℚ) / 1152921504606846976⟩, ⟨(-3760728623579157 : ℚ) / 1152921504606846976, (-877990509685325 : ℚ) / 288230376151711744⟩, ⟨(2762475163956033 : ℚ) / 1152921504606846976, (374847784977159 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg4Trace.Q3.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
