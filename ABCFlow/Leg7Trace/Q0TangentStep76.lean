/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState77
import ABCFlow.Leg7Data.Q0TangentState76
import ABCFlow.Leg7Trace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(213695966057773 : ℚ) / 1152921504606846976, (239238581202297 : ℚ) / 1152921504606846976⟩, ⟨(-32160457126795 : ℚ) / 144115188075855872, (-120236354126357 : ℚ) / 576460752303423488⟩, ⟨(-110388069402299 : ℚ) / 1152921504606846976, (-67255453257607 : ℚ) / 1152921504606846976⟩], ![⟨(841784842385149 : ℚ) / 1152921504606846976, (994744318852897 : ℚ) / 1152921504606846976⟩, ⟨(-666810339679669 : ℚ) / 576460752303423488, (-600677135077693 : ℚ) / 576460752303423488⟩, ⟨(-8786211545925 : ℚ) / 288230376151711744, (167668110405065 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg7Trace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
