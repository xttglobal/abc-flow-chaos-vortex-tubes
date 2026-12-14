/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState124
import ABCFlow.N0ReturnData.Q0TangentState123
import ABCFlow.N0ReturnTrace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(11148689757689 : ℚ) / 36028797018963968, (423324838078777 : ℚ) / 1152921504606846976⟩, ⟨(108926596463257 : ℚ) / 576460752303423488, (8991807501849 : ℚ) / 36028797018963968⟩, ⟨(-252870007121051 : ℚ) / 576460752303423488, (-55029255120947 : ℚ) / 144115188075855872⟩], ![⟨(1553221727531349 : ℚ) / 1152921504606846976, (1863607724443799 : ℚ) / 1152921504606846976⟩, ⟨(1048218879778735 : ℚ) / 1152921504606846976, (342009746047361 : ℚ) / 288230376151711744⟩, ⟨(-2208246087596675 : ℚ) / 1152921504606846976, (-1884236164357433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.N0ReturnTrace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
