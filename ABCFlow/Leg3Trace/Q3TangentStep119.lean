/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState120
import ABCFlow.Leg3Data.Q3TangentState119
import ABCFlow.Leg3Trace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(83428075791351 : ℚ) / 576460752303423488, (99281431766221 : ℚ) / 576460752303423488⟩, ⟨(1495884038849 : ℚ) / 144115188075855872, (3305667920957 : ℚ) / 72057594037927936⟩, ⟨(-289416076181049 : ℚ) / 1152921504606846976, (-265093016177733 : ℚ) / 1152921504606846976⟩], ![⟨(209801521156873 : ℚ) / 288230376151711744, (31366554034703 : ℚ) / 36028797018963968⟩, ⟨(170594496902011 : ℚ) / 1152921504606846976, (375179872755153 : ℚ) / 1152921504606846976⟩, ⟨(-1373123585255817 : ℚ) / 1152921504606846976, (-1223427562568043 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg3Trace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
