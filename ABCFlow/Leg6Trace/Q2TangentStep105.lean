/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState106
import ABCFlow.Leg6Data.Q2TangentState105
import ABCFlow.Leg6Trace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-61914572211479 : ℚ) / 576460752303423488, (-105718756628011 : ℚ) / 1152921504606846976⟩, ⟨(16094013551515 : ℚ) / 1152921504606846976, (16068522767011 : ℚ) / 576460752303423488⟩, ⟨(-32511997323095 : ℚ) / 288230376151711744, (-59857017090719 : ℚ) / 576460752303423488⟩], ![⟨(429435171583377 : ℚ) / 1152921504606846976, (255170538786123 : ℚ) / 576460752303423488⟩, ⟨(-1166212648886193 : ℚ) / 1152921504606846976, (-1131028391025891 : ℚ) / 1152921504606846976⟩, ⟨(-488638093100729 : ℚ) / 1152921504606846976, (-387140081385149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg6Trace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
