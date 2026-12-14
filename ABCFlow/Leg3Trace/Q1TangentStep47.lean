/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState48
import ABCFlow.Leg3Data.Q1TangentState47
import ABCFlow.Leg3Trace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(97962456828865 : ℚ) / 1152921504606846976, (114874683625761 : ℚ) / 1152921504606846976⟩, ⟨(-5164682954649 : ℚ) / 72057594037927936, (-34375683671063 : ℚ) / 576460752303423488⟩, ⟨(34613518916365 : ℚ) / 576460752303423488, (40974526034099 : ℚ) / 576460752303423488⟩], ![⟨(144726540071103 : ℚ) / 288230376151711744, (685435950217509 : ℚ) / 1152921504606846976⟩, ⟨(-64699117521961 : ℚ) / 72057594037927936, (-483988352295667 : ℚ) / 576460752303423488⟩, ⟨(-50879120022599 : ℚ) / 1152921504606846976, (63088746030457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg3Trace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
