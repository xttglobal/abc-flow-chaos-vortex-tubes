/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState43
import ABCFlow.Leg3Data.Q3TangentState42
import ABCFlow.Leg3Trace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(44658881731113 : ℚ) / 1152921504606846976, (26091888367807 : ℚ) / 576460752303423488⟩, ⟨(-16367370718567 : ℚ) / 576460752303423488, (-27107518375519 : ℚ) / 1152921504606846976⟩, ⟨(7643282292643 : ℚ) / 288230376151711744, (140029636661 : ℚ) / 4503599627370496⟩], ![⟨(250476761156435 : ℚ) / 1152921504606846976, (297889442280707 : ℚ) / 1152921504606846976⟩, ⟨(-208898631578769 : ℚ) / 288230376151711744, (-820911734579261 : ℚ) / 1152921504606846976⟩, ⟨(-441294776850187 : ℚ) / 1152921504606846976, (-381644991156841 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg3Trace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
