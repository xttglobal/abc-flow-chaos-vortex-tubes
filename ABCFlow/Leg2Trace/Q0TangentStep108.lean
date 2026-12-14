/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState109
import ABCFlow.Leg2Data.Q0TangentState108
import ABCFlow.Leg2Trace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-20395581461827 : ℚ) / 1152921504606846976, (503714704873 : ℚ) / 576460752303423488⟩, ⟨(-390424880463375 : ℚ) / 1152921504606846976, (-332899250879271 : ℚ) / 1152921504606846976⟩, ⟨(-221339373959183 : ℚ) / 576460752303423488, (-385643970665029 : ℚ) / 1152921504606846976⟩], ![⟨(34664215289097 : ℚ) / 1152921504606846976, (29622616055261 : ℚ) / 288230376151711744⟩, ⟨(-189336422353053 : ℚ) / 144115188075855872, (-1281253051202991 : ℚ) / 1152921504606846976⟩, ⟨(-835600867119863 : ℚ) / 576460752303423488, (-1452388665734113 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg2Trace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
