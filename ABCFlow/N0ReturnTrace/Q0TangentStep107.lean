/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState108
import ABCFlow.N0ReturnData.Q0TangentState107
import ABCFlow.N0ReturnTrace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-43614277157319 : ℚ) / 1152921504606846976, (-9260134109801 : ℚ) / 576460752303423488⟩, ⟨(-477410001085971 : ℚ) / 1152921504606846976, (-408167038412915 : ℚ) / 1152921504606846976⟩, ⟨(-133150151464563 : ℚ) / 288230376151711744, (-231000356957441 : ℚ) / 576460752303423488⟩], ![⟨(-42566761459929 : ℚ) / 1152921504606846976, (24933226119863 : ℚ) / 576460752303423488⟩, ⟨(-864280827286127 : ℚ) / 576460752303423488, (-734156882990763 : ℚ) / 576460752303423488⟩, ⟨(-934324939527797 : ℚ) / 576460752303423488, (-1614848829377971 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.N0ReturnTrace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
