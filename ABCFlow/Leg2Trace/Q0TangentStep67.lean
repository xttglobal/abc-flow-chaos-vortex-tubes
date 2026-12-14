/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState68
import ABCFlow.Leg2Data.Q0TangentState67
import ABCFlow.Leg2Trace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(104739436432487 : ℚ) / 288230376151711744, (118109065709419 : ℚ) / 288230376151711744⟩, ⟨(-454890359927827 : ℚ) / 1152921504606846976, (-101235046652901 : ℚ) / 288230376151711744⟩, ⟨(245095381294407 : ℚ) / 1152921504606846976, (18950735728379 : ℚ) / 72057594037927936⟩], ![⟨(2314897319443919 : ℚ) / 1152921504606846976, (2660372906728055 : ℚ) / 1152921504606846976⟩, ⟨(-2921070467414625 : ℚ) / 1152921504606846976, (-1290780574332887 : ℚ) / 576460752303423488⟩, ⟨(447499140022861 : ℚ) / 288230376151711744, (132549225354617 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg2Trace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
