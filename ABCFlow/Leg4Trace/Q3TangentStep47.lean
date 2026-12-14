/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState48
import ABCFlow.Leg4Data.Q3TangentState47
import ABCFlow.Leg4Trace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(23089055065845 : ℚ) / 288230376151711744, (1693298652439 : ℚ) / 18014398509481984⟩, ⟨(-77648748029587 : ℚ) / 1152921504606846976, (-64583021558561 : ℚ) / 1152921504606846976⟩, ⟨(65577344488293 : ℚ) / 1152921504606846976, (19429755285249 : ℚ) / 288230376151711744⟩], ![⟨(238242613127697 : ℚ) / 576460752303423488, (282616971524677 : ℚ) / 576460752303423488⟩, ⟨(-938802532286385 : ℚ) / 1152921504606846976, (-27741203879903 : ℚ) / 36028797018963968⟩, ⟨(-8103783377663 : ℚ) / 72057594037927936, (-30037110420135 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg4Trace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
