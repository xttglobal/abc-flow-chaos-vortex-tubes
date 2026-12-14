/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState35
import ABCFlow.N0ReturnData.Q0TangentState34
import ABCFlow.N0ReturnTrace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(15659707304793 : ℚ) / 1152921504606846976, (18083638632857 : ℚ) / 1152921504606846976⟩, ⟨(-7954522784885 : ℚ) / 1152921504606846976, (-6444892299615 : ℚ) / 1152921504606846976⟩, ⟨(11424049307225 : ℚ) / 1152921504606846976, (12961963346951 : ℚ) / 1152921504606846976⟩], ![⟨(55111531923907 : ℚ) / 1152921504606846976, (69456344151545 : ℚ) / 1152921504606846976⟩, ⟨(-794393729823945 : ℚ) / 1152921504606846976, (-49165269146149 : ℚ) / 72057594037927936⟩, ⟨(-681971398811617 : ℚ) / 1152921504606846976, (-335125092379795 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.N0ReturnTrace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
