/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState101
import ABCFlow.Leg3Data.Q1TangentState100
import ABCFlow.Leg3Trace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-101198042914045 : ℚ) / 576460752303423488, (-90531220150103 : ℚ) / 576460752303423488⟩, ⟨(-476219859540951 : ℚ) / 576460752303423488, (-434539826928507 : ℚ) / 576460752303423488⟩, ⟨(-504695119273485 : ℚ) / 576460752303423488, (-463870358499731 : ℚ) / 576460752303423488⟩], ![⟨(-736967914952979 : ℚ) / 1152921504606846976, (-158789368322693 : ℚ) / 288230376151711744⟩, ⟨(-1936733150136553 : ℚ) / 576460752303423488, (-3517679821977087 : ℚ) / 1152921504606846976⟩, ⟨(-3988287192813973 : ℚ) / 1152921504606846976, (-3643828149912673 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg3Trace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
