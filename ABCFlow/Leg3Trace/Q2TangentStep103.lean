/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState104
import ABCFlow.Leg3Data.Q2TangentState103
import ABCFlow.Leg3Trace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-135564137786559 : ℚ) / 1152921504606846976, (-108629735132767 : ℚ) / 1152921504606846976⟩, ⟨(-713170326802757 : ℚ) / 1152921504606846976, (-624732148916659 : ℚ) / 1152921504606846976⟩, ⟨(-384964649435611 : ℚ) / 576460752303423488, (-679458049722707 : ℚ) / 1152921504606846976⟩], ![⟨(-111502822150013 : ℚ) / 288230376151711744, (-327889507879817 : ℚ) / 1152921504606846976⟩, ⟨(-2922506218960237 : ℚ) / 1152921504606846976, (-2549109166147545 : ℚ) / 1152921504606846976⟩, ⟨(-95502803600779 : ℚ) / 36028797018963968, (-1340193346242877 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg3Trace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
