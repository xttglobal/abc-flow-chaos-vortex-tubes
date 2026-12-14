/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState8
import ABCFlow.Leg7Data.Q2TangentState7
import ABCFlow.Leg7Trace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-193234648739 : ℚ) / 576460752303423488, (-106732962855 : ℚ) / 576460752303423488⟩, ⟨(-29683609507 : ℚ) / 18014398509481984, (-882167536869 : ℚ) / 576460752303423488⟩, ⟨(600375388591 : ℚ) / 576460752303423488, (1286853091901 : ℚ) / 1152921504606846976⟩], ![⟨(-330528764808617 : ℚ) / 1152921504606846976, (-154026940939859 : ℚ) / 576460752303423488⟩, ⟨(-174238097713169 : ℚ) / 1152921504606846976, (-133983456233891 : ℚ) / 1152921504606846976⟩, ⟨(-154772044182387 : ℚ) / 1152921504606846976, (-63796591003451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg7Trace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
