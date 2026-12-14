/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState74
import ABCFlow.Leg8Data.Q3TangentState73
import ABCFlow.Leg8Trace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(122427135421087 : ℚ) / 576460752303423488, (8697635510731 : ℚ) / 36028797018963968⟩, ⟨(-139833661866473 : ℚ) / 576460752303423488, (-125540439867769 : ℚ) / 576460752303423488⟩, ⟨(-13633531521443 : ℚ) / 576460752303423488, (20368157645101 : ℚ) / 1152921504606846976⟩], ![⟨(508437468564321 : ℚ) / 576460752303423488, (604788383903849 : ℚ) / 576460752303423488⟩, ⟨(-1483291325883475 : ℚ) / 1152921504606846976, (-81018970227959 : ℚ) / 72057594037927936⟩, ⟨(158335827773905 : ℚ) / 576460752303423488, (136125808060403 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg8Trace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
