/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState74
import ABCFlow.N0ReturnData.Q1TangentState73
import ABCFlow.N0ReturnTrace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(224784144941735 : ℚ) / 1152921504606846976, (255217467669393 : ℚ) / 1152921504606846976⟩, ⟨(-257015508006899 : ℚ) / 1152921504606846976, (-231253304366377 : ℚ) / 1152921504606846976⟩, ⟨(-29907987702515 : ℚ) / 1152921504606846976, (865459080431 : ℚ) / 72057594037927936⟩], ![⟨(490995290683903 : ℚ) / 576460752303423488, (1167651792687953 : ℚ) / 1152921504606846976⟩, ⟨(-719515540901743 : ℚ) / 576460752303423488, (-1259386120202699 : ℚ) / 1152921504606846976⟩, ⟨(73067996869713 : ℚ) / 288230376151711744, (513103745241631 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.N0ReturnTrace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
