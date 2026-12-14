/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState32
import ABCFlow.Leg4Data.Q3TangentState31
import ABCFlow.Leg4Trace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(8390471246461 : ℚ) / 1152921504606846976, (2408732987003 : ℚ) / 288230376151711744⟩, ⟨(-212801269819 : ℚ) / 72057594037927936, (-2711872294799 : ℚ) / 1152921504606846976⟩, ⟨(817233493971 : ℚ) / 144115188075855872, (7330392081647 : ℚ) / 1152921504606846976⟩], ![⟨(12763636810649 : ℚ) / 1152921504606846976, (10715522203373 : ℚ) / 576460752303423488⟩, ⟨(-384628275492841 : ℚ) / 576460752303423488, (-755621312091273 : ℚ) / 1152921504606846976⟩, ⟨(-350481877681833 : ℚ) / 576460752303423488, (-693343016323361 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg4Trace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
