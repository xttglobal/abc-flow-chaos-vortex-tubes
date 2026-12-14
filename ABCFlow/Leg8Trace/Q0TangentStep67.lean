/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState68
import ABCFlow.Leg8Data.Q0TangentState67
import ABCFlow.Leg8Trace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(122173702480155 : ℚ) / 288230376151711744, (275221060413409 : ℚ) / 576460752303423488⟩, ⟨(-530037727431027 : ℚ) / 1152921504606846976, (-29504794832261 : ℚ) / 72057594037927936⟩, ⟨(72142739641275 : ℚ) / 288230376151711744, (88959699852601 : ℚ) / 288230376151711744⟩], ![⟨(2370526643327945 : ℚ) / 1152921504606846976, (1360066030007459 : ℚ) / 576460752303423488⟩, ⟨(-2984044029915131 : ℚ) / 1152921504606846976, (-2639056853129651 : ℚ) / 1152921504606846976⟩, ⟨(1837756566535789 : ℚ) / 1152921504606846976, (2173244145823793 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg8Trace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
