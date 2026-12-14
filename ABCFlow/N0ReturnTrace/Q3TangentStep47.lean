/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState48
import ABCFlow.N0ReturnData.Q3TangentState47
import ABCFlow.N0ReturnTrace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(112914378323457 : ℚ) / 1152921504606846976, (66198476350397 : ℚ) / 576460752303423488⟩, ⟨(-95231859598799 : ℚ) / 1152921504606846976, (-4952137811427 : ℚ) / 72057594037927936⟩, ⟨(79724368577229 : ℚ) / 1152921504606846976, (47181175512181 : ℚ) / 576460752303423488⟩], ![⟨(296740176102833 : ℚ) / 576460752303423488, (702552057807945 : ℚ) / 1152921504606846976⟩, ⟨(-1049991571127075 : ℚ) / 1152921504606846976, (-490302388097979 : ℚ) / 576460752303423488⟩, ⟨(-41822393579331 : ℚ) / 1152921504606846976, (37087246940519 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.N0ReturnTrace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
