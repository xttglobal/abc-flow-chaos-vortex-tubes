/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState20
import ABCFlow.Leg3Data.Q3TangentState19
import ABCFlow.Leg3Trace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1906423800711 : ℚ) / 1152921504606846976, (2168217121307 : ℚ) / 1152921504606846976⟩, ⟨(-155629229625 : ℚ) / 576460752303423488, (-273419750715 : ℚ) / 1152921504606846976⟩, ⟨(2103401421833 : ℚ) / 1152921504606846976, (1152633680589 : ℚ) / 576460752303423488⟩], ![⟨(-85152185550037 : ℚ) / 1152921504606846976, (-72212000226951 : ℚ) / 1152921504606846976⟩, ⟨(-513867075399613 : ℚ) / 1152921504606846976, (-486107412718907 : ℚ) / 1152921504606846976⟩, ⟨(-119927410155811 : ℚ) / 288230376151711744, (-7069685964399 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg3Trace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
