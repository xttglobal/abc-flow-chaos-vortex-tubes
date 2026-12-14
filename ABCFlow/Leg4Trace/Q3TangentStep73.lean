/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState74
import ABCFlow.Leg4Data.Q3TangentState73
import ABCFlow.Leg4Trace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(248953997011923 : ℚ) / 1152921504606846976, (285813138294677 : ℚ) / 1152921504606846976⟩, ⟨(-284444177126397 : ℚ) / 1152921504606846976, (-15673442580209 : ℚ) / 72057594037927936⟩, ⟨(28953736836971 : ℚ) / 1152921504606846976, (38561891117791 : ℚ) / 576460752303423488⟩], ![⟨(284821473956327 : ℚ) / 288230376151711744, (1361376616063091 : ℚ) / 1152921504606846976⟩, ⟨(-1607669371727607 : ℚ) / 1152921504606846976, (-692741093336623 : ℚ) / 576460752303423488⟩, ⟨(281042242969861 : ℚ) / 576460752303423488, (404847953408653 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg4Trace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
