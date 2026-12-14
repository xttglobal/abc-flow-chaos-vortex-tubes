/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState105
import ABCFlow.Leg6Data.Q3TangentState104
import ABCFlow.Leg6Trace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-52994483172217 : ℚ) / 576460752303423488, (-45301806511175 : ℚ) / 576460752303423488⟩, ⟨(325375856931 : ℚ) / 144115188075855872, (8148175060431 : ℚ) / 576460752303423488⟩, ⟨(-119953517121057 : ℚ) / 1152921504606846976, (-55799199762379 : ℚ) / 576460752303423488⟩], ![⟨(45577075944177 : ℚ) / 144115188075855872, (433277561669745 : ℚ) / 1152921504606846976⟩, ⟨(-1136154826326767 : ℚ) / 1152921504606846976, (-1111060447554731 : ℚ) / 1152921504606846976⟩, ⟨(-143718737399333 : ℚ) / 288230376151711744, (-242771378008261 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg6Trace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
