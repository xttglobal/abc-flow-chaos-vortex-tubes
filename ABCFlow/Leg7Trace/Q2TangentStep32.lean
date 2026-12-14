/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState33
import ABCFlow.Leg7Data.Q2TangentState32
import ABCFlow.Leg7Trace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(89927115269 : ℚ) / 9007199254740992, (13214512845621 : ℚ) / 1152921504606846976⟩, ⟨(-2422231335157 : ℚ) / 576460752303423488, (-3886699897771 : ℚ) / 1152921504606846976⟩, ⟨(8779391853713 : ℚ) / 1152921504606846976, (4926226396885 : ℚ) / 576460752303423488⟩], ![⟨(29068874988637 : ℚ) / 1152921504606846976, (39683469429697 : ℚ) / 1152921504606846976⟩, ⟨(-413181998343 : ℚ) / 562949953421312, (-829684195011723 : ℚ) / 1152921504606846976⟩, ⟨(-761588929112495 : ℚ) / 1152921504606846976, (-376817997779485 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg7Trace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
