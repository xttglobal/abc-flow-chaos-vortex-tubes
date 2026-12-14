/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState130
import ABCFlow.Leg4Data.Q0TangentState129
import ABCFlow.Leg4Trace.Q0Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(627132011004837 : ℚ) / 1152921504606846976, (321369605935857 : ℚ) / 576460752303423488⟩, ⟨(244788612229389 : ℚ) / 576460752303423488, (251612697738299 : ℚ) / 576460752303423488⟩, ⟨(-362383403222371 : ℚ) / 576460752303423488, (-708131775708063 : ℚ) / 1152921504606846976⟩], ![⟨(634176193041737 : ℚ) / 288230376151711744, (1320552211971489 : ℚ) / 576460752303423488⟩, ⟨(2065712800926741 : ℚ) / 1152921504606846976, (2154872278946111 : ℚ) / 1152921504606846976⟩, ⟨(-2990535722884657 : ℚ) / 1152921504606846976, (-1438683333420989 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg4Trace.Q0.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
