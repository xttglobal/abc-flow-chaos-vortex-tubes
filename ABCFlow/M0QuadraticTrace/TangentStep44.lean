/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState45
import ABCFlow.M0QuadraticData.TangentState44
import ABCFlow.M0QuadraticTrace.Step44

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step44 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(-35772285291309 : ℚ) / 576460752303423488, (-30485363648307 : ℚ) / 576460752303423488⟩, ⟨(19191262200481 : ℚ) / 576460752303423488, (46218423271643 : ℚ) / 1152921504606846976⟩, ⟨(-51945163436703 : ℚ) / 1152921504606846976, (-43766310717653 : ℚ) / 1152921504606846976⟩], ![⟨(164032070123489 : ℚ) / 576460752303423488, (391271832596559 : ℚ) / 1152921504606846976⟩, ⟨(277503656549109 : ℚ) / 1152921504606846976, (357273148363671 : ℚ) / 1152921504606846976⟩, ⟨(414390324691029 : ℚ) / 576460752303423488, (854320534702983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts M0QuadraticTrace.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
