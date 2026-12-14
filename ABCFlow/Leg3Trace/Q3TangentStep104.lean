/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState105
import ABCFlow.Leg3Data.Q3TangentState104
import ABCFlow.Leg3Trace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-111017940814125 : ℚ) / 1152921504606846976, (-84211647665279 : ℚ) / 1152921504606846976⟩, ⟨(-317838003232057 : ℚ) / 576460752303423488, (-551573523849751 : ℚ) / 1152921504606846976⟩, ⟨(-345159943539989 : ℚ) / 576460752303423488, (-603268736467747 : ℚ) / 1152921504606846976⟩], ![⟨(-344794873916575 : ℚ) / 1152921504606846976, (-56932364685603 : ℚ) / 288230376151711744⟩, ⟨(-2619070551165425 : ℚ) / 1152921504606846976, (-70707638812071 : ℚ) / 36028797018963968⟩, ⟨(-2752604005384553 : ℚ) / 1152921504606846976, (-2391146354461493 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg3Trace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
