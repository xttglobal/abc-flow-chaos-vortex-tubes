/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState66
import ABCFlow.N0ReturnData.Q0TangentState65
import ABCFlow.N0ReturnTrace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(139295212984841 : ℚ) / 288230376151711744, (305999758092683 : ℚ) / 576460752303423488⟩, ⟨(-292206629482023 : ℚ) / 576460752303423488, (-66838616211759 : ℚ) / 144115188075855872⟩, ⟨(380510699950599 : ℚ) / 1152921504606846976, (438189599618527 : ℚ) / 1152921504606846976⟩], ![⟨(2952840845559409 : ℚ) / 1152921504606846976, (3285463249712185 : ℚ) / 1152921504606846976⟩, ⟨(-3526402272315023 : ℚ) / 1152921504606846976, (-1604352615908499 : ℚ) / 576460752303423488⟩, ⟨(2401931448998085 : ℚ) / 1152921504606846976, (1351511756826233 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.N0ReturnTrace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
