/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState27
import ABCFlow.Leg2Data.Q3TangentState26
import ABCFlow.Leg2Trace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(1235783468929 : ℚ) / 288230376151711744, (2811450227681 : ℚ) / 576460752303423488⟩, ⟨(-1151838097719 : ℚ) / 1152921504606846976, (-884901409517 : ℚ) / 1152921504606846976⟩, ⟨(2206427565145 : ℚ) / 576460752303423488, (1220373430863 : ℚ) / 288230376151711744⟩], ![⟨(-19245554294685 : ℚ) / 1152921504606846976, (-11363017432257 : ℚ) / 1152921504606846976⟩, ⟨(-693221285967577 : ℚ) / 1152921504606846976, (-83639339772455 : ℚ) / 144115188075855872⟩, ⟨(-644238893908609 : ℚ) / 1152921504606846976, (-311523504341591 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg2Trace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
