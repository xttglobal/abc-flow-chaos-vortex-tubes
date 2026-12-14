/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState55
import ABCFlow.Leg8Data.Q1TangentState54
import ABCFlow.Leg8Trace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(355464127059507 : ℚ) / 1152921504606846976, (102704118032555 : ℚ) / 288230376151711744⟩, ⟨(-341926758902673 : ℚ) / 1152921504606846976, (-36290795235943 : ℚ) / 144115188075855872⟩, ⟨(133764336562777 : ℚ) / 576460752303423488, (155786472943033 : ℚ) / 576460752303423488⟩], ![⟨(1813764569604303 : ℚ) / 1152921504606846976, (131729007267549 : ℚ) / 72057594037927936⟩, ⟨(-2208328573781163 : ℚ) / 1152921504606846976, (-971576704540097 : ℚ) / 576460752303423488⟩, ⟨(1171572814975607 : ℚ) / 1152921504606846976, (1449461080455305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg8Trace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
