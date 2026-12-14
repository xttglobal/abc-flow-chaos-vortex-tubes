/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState124
import ABCFlow.Leg3Data.Q1TangentState123
import ABCFlow.Leg3Trace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(309369830270437 : ℚ) / 1152921504606846976, (366559295596289 : ℚ) / 1152921504606846976⟩, ⟨(92781878198009 : ℚ) / 576460752303423488, (246128246297121 : ℚ) / 1152921504606846976⟩, ⟨(-220152340459919 : ℚ) / 576460752303423488, (-384305615163753 : ℚ) / 1152921504606846976⟩], ![⟨(1519879270548843 : ℚ) / 1152921504606846976, (455089944243419 : ℚ) / 288230376151711744⟩, ⟨(1009947908769355 : ℚ) / 1152921504606846976, (1322037113526281 : ℚ) / 1152921504606846976⟩, ⟨(-1083201669424573 : ℚ) / 576460752303423488, (-926719589378331 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg3Trace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
