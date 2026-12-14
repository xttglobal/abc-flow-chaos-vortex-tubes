/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState67
import ABCFlow.Leg6Data.Q2TangentState66
import ABCFlow.Leg6Trace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(-127830789192591 : ℚ) / 1152921504606846976, (-125156505711025 : ℚ) / 1152921504606846976⟩, ⟨(-78424763354357 : ℚ) / 576460752303423488, (-38233577575515 : ℚ) / 288230376151711744⟩, ⟨(108919924717563 : ℚ) / 1152921504606846976, (115508732984451 : ℚ) / 1152921504606846976⟩], ![⟨(-563314407786441 : ℚ) / 576460752303423488, (-1102353084419809 : ℚ) / 1152921504606846976⟩, ⟨(-1585878431951917 : ℚ) / 1152921504606846976, (-1556642216895991 : ℚ) / 1152921504606846976⟩, ⟨(1052648782639999 : ℚ) / 1152921504606846976, (567758925197619 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg6Trace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
