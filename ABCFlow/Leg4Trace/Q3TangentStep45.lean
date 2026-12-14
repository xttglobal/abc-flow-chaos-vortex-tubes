/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState46
import ABCFlow.Leg4Data.Q3TangentState45
import ABCFlow.Leg4Trace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(33634884365153 : ℚ) / 576460752303423488, (19710188993641 : ℚ) / 288230376151711744⟩, ⟨(-26879960625923 : ℚ) / 576460752303423488, (-44648749112509 : ℚ) / 1152921504606846976⟩, ⟨(23470481144233 : ℚ) / 576460752303423488, (55477231605987 : ℚ) / 1152921504606846976⟩], ![⟨(340286799559243 : ℚ) / 1152921504606846976, (404248492332847 : ℚ) / 1152921504606846976⟩, ⟨(-852621014435605 : ℚ) / 1152921504606846976, (-824637954406331 : ℚ) / 1152921504606846976⟩, ⟨(-293599130210975 : ℚ) / 1152921504606846976, (-108161819717399 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg4Trace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
