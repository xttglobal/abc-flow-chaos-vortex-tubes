/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState105
import ABCFlow.N0ReturnData.Q3TangentState104
import ABCFlow.N0ReturnTrace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-121414923831489 : ℚ) / 1152921504606846976, (-90994346465909 : ℚ) / 1152921504606846976⟩, ⟨(-351651231581853 : ℚ) / 576460752303423488, (-304570552050629 : ℚ) / 576460752303423488⟩, ⟨(-382376542419339 : ℚ) / 576460752303423488, (-667070702921731 : ℚ) / 1152921504606846976⟩], ![⟨(-328913768984167 : ℚ) / 1152921504606846976, (-52848222925465 : ℚ) / 288230376151711744⟩, ⟨(-2570055025948737 : ℚ) / 1152921504606846976, (-2216354417090169 : ℚ) / 1152921504606846976⟩, ⟨(-2702892449953117 : ℚ) / 1152921504606846976, (-1171885253309077 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.N0ReturnTrace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
