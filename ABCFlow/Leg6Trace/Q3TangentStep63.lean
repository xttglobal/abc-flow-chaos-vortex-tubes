/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState64
import ABCFlow.Leg6Data.Q3TangentState63
import ABCFlow.Leg6Trace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(-60842485330311 : ℚ) / 576460752303423488, (-109923134388715 : ℚ) / 1152921504606846976⟩, ⟨(-9559358713315 : ℚ) / 72057594037927936, (-70727682942681 : ℚ) / 576460752303423488⟩, ⟨(54981302072955 : ℚ) / 576460752303423488, (117872407749487 : ℚ) / 1152921504606846976⟩], ![⟨(-1064164373021943 : ℚ) / 1152921504606846976, (-474179190803761 : ℚ) / 576460752303423488⟩, ⟨(-95544416312677 : ℚ) / 72057594037927936, (-1404983505426125 : ℚ) / 1152921504606846976⟩, ⟨(1131804773461987 : ℚ) / 1152921504606846976, (1194403700958449 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg6Trace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
