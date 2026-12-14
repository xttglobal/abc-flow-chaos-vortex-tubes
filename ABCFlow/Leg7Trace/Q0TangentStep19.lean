/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState20
import ABCFlow.Leg7Data.Q0TangentState19
import ABCFlow.Leg7Trace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1100765079317 : ℚ) / 576460752303423488, (156280352787 : ℚ) / 72057594037927936⟩, ⟨(-100034610283 : ℚ) / 288230376151711744, (-354323813171 : ℚ) / 1152921504606846976⟩, ⟨(1200211491581 : ℚ) / 576460752303423488, (2630023178545 : ℚ) / 1152921504606846976⟩], ![⟨(-84543352393245 : ℚ) / 1152921504606846976, (-71717246334045 : ℚ) / 1152921504606846976⟩, ⟨(-525627426006055 : ℚ) / 1152921504606846976, (-495436571743857 : ℚ) / 1152921504606846976⟩, ⟨(-31076304393301 : ℚ) / 72057594037927936, (-234122112372087 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg7Trace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
