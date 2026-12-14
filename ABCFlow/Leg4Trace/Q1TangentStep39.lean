/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState40
import ABCFlow.Leg4Data.Q1TangentState39
import ABCFlow.Leg4Trace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(1664216136851 : ℚ) / 72057594037927936, (31001558654703 : ℚ) / 1152921504606846976⟩, ⟨(-17483637270451 : ℚ) / 1152921504606846976, (-7204994184621 : ℚ) / 576460752303423488⟩, ⟨(9163222988723 : ℚ) / 576460752303423488, (10634490502765 : ℚ) / 576460752303423488⟩], ![⟨(29643469632949 : ℚ) / 288230376151711744, (142865186622275 : ℚ) / 1152921504606846976⟩, ⟨(-196083622857481 : ℚ) / 288230376151711744, (-390991915379577 : ℚ) / 576460752303423488⟩, ⟨(-595759459516885 : ℚ) / 1152921504606846976, (-280281699441115 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg4Trace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
