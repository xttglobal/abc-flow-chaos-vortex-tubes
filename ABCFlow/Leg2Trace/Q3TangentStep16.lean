/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState17
import ABCFlow.Leg2Data.Q3TangentState16
import ABCFlow.Leg2Trace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(167532055091 : ℚ) / 144115188075855872, (1558857963193 : ℚ) / 1152921504606846976⟩, ⟨(-255669793481 : ℚ) / 576460752303423488, (-103247358631 : ℚ) / 288230376151711744⟩, ⟨(875567211155 : ℚ) / 576460752303423488, (1898794803925 : ℚ) / 1152921504606846976⟩], ![⟨(-128513785947625 : ℚ) / 1152921504606846976, (-13839442076971 : ℚ) / 144115188075855872⟩, ⟨(-431382065753315 : ℚ) / 1152921504606846976, (-404269856346157 : ℚ) / 1152921504606846976⟩, ⟨(-199125422647339 : ℚ) / 576460752303423488, (-185374446382077 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg2Trace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
