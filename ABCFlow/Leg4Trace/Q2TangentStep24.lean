/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState25
import ABCFlow.Leg4Data.Q2TangentState24
import ABCFlow.Leg4Trace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1681901439317 : ℚ) / 576460752303423488, (3815923898783 : ℚ) / 1152921504606846976⟩, ⟨(-604839841431 : ℚ) / 1152921504606846976, (-7349501417 : ℚ) / 18014398509481984⟩, ⟨(98995876131 : ℚ) / 36028797018963968, (1747717926965 : ℚ) / 576460752303423488⟩], ![⟨(-19346519008805 : ℚ) / 576460752303423488, (-15321103691273 : ℚ) / 576460752303423488⟩, ⟨(-645985296337523 : ℚ) / 1152921504606846976, (-619849621338723 : ℚ) / 1152921504606846976⟩, ⟨(-303787454606351 : ℚ) / 576460752303423488, (-582970741625159 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg4Trace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
