/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState104
import ABCFlow.N0ReturnData.Q0TangentState103
import ABCFlow.N0ReturnTrace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-148336163807957 : ℚ) / 1152921504606846976, (-58923234477149 : ℚ) / 576460752303423488⟩, ⟨(-196727301410763 : ℚ) / 288230376151711744, (-343757503244761 : ℚ) / 576460752303423488⟩, ⟨(-850785870501073 : ℚ) / 1152921504606846976, (-748757385627479 : ℚ) / 1152921504606846976⟩], ![⟨(-423597057186371 : ℚ) / 1152921504606846976, (-152642625072349 : ℚ) / 576460752303423488⟩, ⟨(-2837736857487021 : ℚ) / 1152921504606846976, (-617206890270707 : ℚ) / 288230376151711744⟩, ⟨(-2969065869018383 : ℚ) / 1152921504606846976, (-2596985662092891 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.N0ReturnTrace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
