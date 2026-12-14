/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState27
import ABCFlow.Leg3Data.Q2TangentState26
import ABCFlow.Leg3Trace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4603019970297 : ℚ) / 1152921504606846976, (5236143599413 : ℚ) / 1152921504606846976⟩, ⟨(-536967804901 : ℚ) / 576460752303423488, (-825188968749 : ℚ) / 1152921504606846976⟩, ⟨(128386879817 : ℚ) / 36028797018963968, (4544845649421 : ℚ) / 1152921504606846976⟩], ![⟨(-19748416340925 : ℚ) / 1152921504606846976, (-1491156032295 : ℚ) / 144115188075855872⟩, ⟨(-692783386894997 : ℚ) / 1152921504606846976, (-334368880973857 : ℚ) / 576460752303423488⟩, ⟨(-644399010082865 : ℚ) / 1152921504606846976, (-623195172277111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg3Trace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
