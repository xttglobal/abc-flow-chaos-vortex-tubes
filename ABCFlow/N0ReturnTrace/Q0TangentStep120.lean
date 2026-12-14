/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState121
import ABCFlow.N0ReturnData.Q0TangentState120
import ABCFlow.N0ReturnTrace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(224909880695725 : ℚ) / 1152921504606846976, (133955395176615 : ℚ) / 576460752303423488⟩, ⟨(31547302281355 : ℚ) / 576460752303423488, (7176165359993 : ℚ) / 72057594037927936⟩, ⟨(-361894570510295 : ℚ) / 1152921504606846976, (-324262092752929 : ℚ) / 1152921504606846976⟩], ![⟨(494119065279941 : ℚ) / 576460752303423488, (1186209701004829 : ℚ) / 1152921504606846976⟩, ⟨(95639598445867 : ℚ) / 288230376151711744, (612647659114741 : ℚ) / 1152921504606846976⟩, ⟨(-1535833206711157 : ℚ) / 1152921504606846976, (-167552080995079 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.N0ReturnTrace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
