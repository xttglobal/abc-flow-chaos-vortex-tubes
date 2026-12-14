/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState132
import ABCFlow.Leg6Data.Q0TangentState131
import ABCFlow.Leg6Trace.Q0Step131

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step131 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step131
  inputBox := box131
  outputBox := box132
  tubeBox := ![![⟨(-541959122626105 : ℚ) / 1152921504606846976, (-236300619820095 : ℚ) / 576460752303423488⟩, ⟨(27790931995831 : ℚ) / 72057594037927936, (127034422057351 : ℚ) / 288230376151711744⟩, ⟨(-193346699821949 : ℚ) / 1152921504606846976, (-13543821316435 : ℚ) / 144115188075855872⟩], ![⟨(1710204566907777 : ℚ) / 1152921504606846976, (2063786795744649 : ℚ) / 1152921504606846976⟩, ⟨(-2483314888031973 : ℚ) / 1152921504606846976, (-1064206579454485 : ℚ) / 576460752303423488⟩, ⟨(1169160037621749 : ℚ) / 1152921504606846976, (1522020685713871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step131_accepted : step131.check = true := by
  apply step131.check_of_parts ABCFlow.Leg6Trace.Q0.step131_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
