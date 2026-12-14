/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState4
import ABCFlow.Leg6Data.Q0TangentState3
import ABCFlow.Leg6Trace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-12666711926577 : ℚ) / 1152921504606846976, (-1558735730863 : ℚ) / 144115188075855872⟩, ⟨(-5436032106625 : ℚ) / 1152921504606846976, (-7947364431 : ℚ) / 2251799813685248⟩, ⟨(413716081019 : ℚ) / 576460752303423488, (540906891897 : ℚ) / 576460752303423488⟩], ![⟨(-8624297445711 : ℚ) / 1152921504606846976, (-5208356286467 : ℚ) / 1152921504606846976⟩, ⟨(105021987504451 : ℚ) / 1152921504606846976, (106499722168785 : ℚ) / 1152921504606846976⟩, ⟨(19607233582007 : ℚ) / 576460752303423488, (52729631112883 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg6Trace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
