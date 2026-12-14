/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState41
import ABCFlow.N0ReturnData.Q0TangentState40
import ABCFlow.N0ReturnTrace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(2373211057345 : ℚ) / 72057594037927936, (44264205310469 : ℚ) / 1152921504606846976⟩, ⟨(-25965545067769 : ℚ) / 1152921504606846976, (-10719002450991 : ℚ) / 576460752303423488⟩, ⟨(25986421786951 : ℚ) / 1152921504606846976, (30262620549339 : ℚ) / 1152921504606846976⟩], ![⟨(179711314847417 : ℚ) / 1152921504606846976, (214606987151307 : ℚ) / 1152921504606846976⟩, ⟨(-407008421061473 : ℚ) / 576460752303423488, (-807148219829729 : ℚ) / 1152921504606846976⟩, ⟨(-534451994141401 : ℚ) / 1152921504606846976, (-244379973717075 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.N0ReturnTrace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
