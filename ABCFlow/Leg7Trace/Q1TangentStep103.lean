/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState104
import ABCFlow.Leg7Data.Q1TangentState103
import ABCFlow.Leg7Trace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-6363928308617 : ℚ) / 36028797018963968, (-168659397287291 : ℚ) / 1152921504606846976⟩, ⟨(-506413494217177 : ℚ) / 576460752303423488, (-224260873814135 : ℚ) / 288230376151711744⟩, ⟨(-1087476999921367 : ℚ) / 1152921504606846976, (-968890117574501 : ℚ) / 1152921504606846976⟩], ![⟨(-302897811039705 : ℚ) / 576460752303423488, (-234546058888021 : ℚ) / 576460752303423488⟩, ⟨(-3609283610883229 : ℚ) / 1152921504606846976, (-1589894157343533 : ℚ) / 576460752303423488⟩, ⟨(-468843155964275 : ℚ) / 144115188075855872, (-829322342293233 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg7Trace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
