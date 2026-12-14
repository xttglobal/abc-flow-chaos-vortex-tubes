/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState48
import ABCFlow.Leg3Data.Q3TangentState47
import ABCFlow.Leg3Trace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(97864828329123 : ℚ) / 1152921504606846976, (114759977885785 : ℚ) / 1152921504606846976⟩, ⟨(-5157594717931 : ℚ) / 72057594037927936, (-17164085080191 : ℚ) / 288230376151711744⟩, ⟨(34572084017337 : ℚ) / 576460752303423488, (81850745486169 : ℚ) / 1152921504606846976⟩], ![⟨(581402696057383 : ℚ) / 1152921504606846976, (344178188778177 : ℚ) / 576460752303423488⟩, ⟨(-129771579343817 : ℚ) / 144115188075855872, (-970686821000443 : ℚ) / 1152921504606846976⟩, ⟨(-50458852905193 : ℚ) / 1152921504606846976, (31918211526585 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg3Trace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
