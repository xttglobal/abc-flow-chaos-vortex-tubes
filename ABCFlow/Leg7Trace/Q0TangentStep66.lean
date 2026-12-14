/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState67
import ABCFlow.Leg7Data.Q0TangentState66
import ABCFlow.Leg7Trace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(641231175404343 : ℚ) / 1152921504606846976, (87886021800311 : ℚ) / 144115188075855872⟩, ⟨(-335713490046713 : ℚ) / 576460752303423488, (-615592367921663 : ℚ) / 1152921504606846976⟩, ⟨(220452265154497 : ℚ) / 576460752303423488, (252908135296973 : ℚ) / 576460752303423488⟩], ![⟨(3317262763943075 : ℚ) / 1152921504606846976, (921144582449045 : ℚ) / 288230376151711744⟩, ⟨(-1973924341709457 : ℚ) / 576460752303423488, (-449842160534803 : ℚ) / 144115188075855872⟩, ⟨(1349487018544331 : ℚ) / 576460752303423488, (3029798248059153 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg7Trace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
