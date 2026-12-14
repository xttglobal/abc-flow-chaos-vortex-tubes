/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState89
import ABCFlow.N0ReturnData.Q0TangentState88
import ABCFlow.N0ReturnTrace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-27855087643115 : ℚ) / 1152921504606846976, (1254968785913 : ℚ) / 1152921504606846976⟩, ⟨(-79139033172899 : ℚ) / 144115188075855872, (-555089318722395 : ℚ) / 1152921504606846976⟩, ⟨(-42418415106725 : ℚ) / 72057594037927936, (-302191599958541 : ℚ) / 576460752303423488⟩], ![⟨(-167767046706273 : ℚ) / 1152921504606846976, (-2149399443181 : ℚ) / 36028797018963968⟩, ⟨(-1164618129861687 : ℚ) / 576460752303423488, (-2047459933949267 : ℚ) / 1152921504606846976⟩, ⟨(-1144868646958309 : ℚ) / 576460752303423488, (-2007425271595997 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.N0ReturnTrace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
