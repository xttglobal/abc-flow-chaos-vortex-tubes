/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState26
import ABCFlow.N0ReturnData.Q3TangentState25
import ABCFlow.N0ReturnTrace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(2339345690647 : ℚ) / 576460752303423488, (166055957135 : ℚ) / 36028797018963968⟩, ⟨(-951498113951 : ℚ) / 1152921504606846976, (-730968819415 : ℚ) / 1152921504606846976⟩, ⟨(4294781874929 : ℚ) / 1152921504606846976, (4743642142683 : ℚ) / 1152921504606846976⟩], ![⟨(-3383987573847 : ℚ) / 144115188075855872, (-2370023689905 : ℚ) / 144115188075855872⟩, ⟨(-671080015591621 : ℚ) / 1152921504606846976, (-645704719214247 : ℚ) / 1152921504606846976⟩, ⟨(-78189214784695 : ℚ) / 144115188075855872, (-602560918265925 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.N0ReturnTrace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
