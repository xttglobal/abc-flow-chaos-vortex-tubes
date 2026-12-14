/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState7
import ABCFlow.Leg3Data.Q1TangentState6
import ABCFlow.Leg3Trace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-438486428797 : ℚ) / 1152921504606846976, (-315788992853 : ℚ) / 1152921504606846976⟩, ⟨(-1692327335299 : ℚ) / 1152921504606846976, (-1606467329861 : ℚ) / 1152921504606846976⟩, ⟨(958056971367 : ℚ) / 1152921504606846976, (530758229301 : ℚ) / 576460752303423488⟩], ![⟨(-351619507367745 : ℚ) / 1152921504606846976, (-166554058165461 : ℚ) / 576460752303423488⟩, ⟨(-141855966531055 : ℚ) / 1152921504606846976, (-98085223181675 : ℚ) / 1152921504606846976⟩, ⟨(-119960798102687 : ℚ) / 1152921504606846976, (-2981619884663 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg3Trace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
