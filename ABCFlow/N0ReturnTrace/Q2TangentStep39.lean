/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState40
import ABCFlow.N0ReturnData.Q2TangentState39
import ABCFlow.N0ReturnTrace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(32605565734099 : ℚ) / 1152921504606846976, (1186160961771 : ℚ) / 36028797018963968⟩, ⟨(-21424838659511 : ℚ) / 1152921504606846976, (-17654402314695 : ℚ) / 1152921504606846976⟩, ⟨(5598516445485 : ℚ) / 288230376151711744, (12987954570143 : ℚ) / 576460752303423488⟩], ![⟨(151204460231879 : ℚ) / 1152921504606846976, (45282121414511 : ℚ) / 288230376151711744⟩, ⟨(-404888156556195 : ℚ) / 576460752303423488, (-402558274089615 : ℚ) / 576460752303423488⟩, ⟨(-574020905922305 : ℚ) / 1152921504606846976, (-534707663683823 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.N0ReturnTrace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
