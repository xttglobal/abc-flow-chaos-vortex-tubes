/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState126
import ABCFlow.N0ReturnData.Q3TangentState125
import ABCFlow.N0ReturnTrace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(14977223241743 : ℚ) / 36028797018963968, (563441516586763 : ℚ) / 1152921504606846976⟩, ⟨(346079297344199 : ℚ) / 1152921504606846976, (836357172523 : ℚ) / 2251799813685248⟩, ⟨(-160196324073813 : ℚ) / 288230376151711744, (-278830679683481 : ℚ) / 576460752303423488⟩], ![⟨(2103699073543461 : ℚ) / 1152921504606846976, (2503343744457527 : ℚ) / 1152921504606846976⟩, ⟨(1619090461037157 : ℚ) / 1152921504606846976, (2004168749464615 : ℚ) / 1152921504606846976⟩, ⟨(-2854246647435647 : ℚ) / 1152921504606846976, (-1221556372708359 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.N0ReturnTrace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
