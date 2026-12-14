/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState42
import ABCFlow.Leg6Data.Q3TangentState41
import ABCFlow.Leg6Trace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(14750257988781 : ℚ) / 1152921504606846976, (15501234963349 : ℚ) / 1152921504606846976⟩, ⟨(-12325646359523 : ℚ) / 576460752303423488, (-11743078227139 : ℚ) / 576460752303423488⟩, ⟨(5020537953065 : ℚ) / 1152921504606846976, (1759711685571 : ℚ) / 288230376151711744⟩], ![⟨(36624463619505 : ℚ) / 288230376151711744, (83541688992841 : ℚ) / 576460752303423488⟩, ⟨(233808391057491 : ℚ) / 1152921504606846976, (152175963348823 : ℚ) / 576460752303423488⟩, ⟨(153809739370085 : ℚ) / 288230376151711744, (166533318765827 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg6Trace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
