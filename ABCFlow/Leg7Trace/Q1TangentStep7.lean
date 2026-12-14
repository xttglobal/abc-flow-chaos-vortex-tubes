/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState8
import ABCFlow.Leg7Data.Q1TangentState7
import ABCFlow.Leg7Trace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-193233835083 : ℚ) / 576460752303423488, (-13341789323 : ℚ) / 72057594037927936⟩, ⟨(-474930924651 : ℚ) / 288230376151711744, (-1764297553665 : ℚ) / 1152921504606846976⟩, ⟨(1200847276815 : ℚ) / 1152921504606846976, (1286964332991 : ℚ) / 1152921504606846976⟩], ![⟨(-165273181286307 : ℚ) / 576460752303423488, (-154036767976699 : ℚ) / 576460752303423488⟩, ⟨(-174247050324975 : ℚ) / 1152921504606846976, (-133990825389631 : ℚ) / 1152921504606846976⟩, ⟨(-38681385286823 : ℚ) / 288230376151711744, (-127548913430877 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg7Trace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
