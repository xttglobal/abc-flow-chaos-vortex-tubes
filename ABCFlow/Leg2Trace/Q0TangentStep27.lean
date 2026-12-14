/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState28
import ABCFlow.Leg2Data.Q0TangentState27
import ABCFlow.Leg2Trace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(2812737670589 : ℚ) / 576460752303423488, (801306400229 : ℚ) / 144115188075855872⟩, ⟨(-1493709261475 : ℚ) / 1152921504606846976, (-1153228043259 : ℚ) / 1152921504606846976⟩, ⟨(4883440219329 : ℚ) / 1152921504606846976, (5412199849273 : ℚ) / 1152921504606846976⟩], ![⟨(-733351499053 : ℚ) / 72057594037927936, (-1927044747983 : ℚ) / 576460752303423488⟩, ⟨(-712736463350941 : ℚ) / 1152921504606846976, (-690247993889261 : ℚ) / 1152921504606846976⟩, ⟨(-659785146016577 : ℚ) / 1152921504606846976, (-640786013916557 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg2Trace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
