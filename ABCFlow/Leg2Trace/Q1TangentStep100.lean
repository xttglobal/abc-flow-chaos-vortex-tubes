/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState101
import ABCFlow.Leg2Data.Q1TangentState100
import ABCFlow.Leg2Trace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-105618529914721 : ℚ) / 576460752303423488, (-187851793492159 : ℚ) / 1152921504606846976⟩, ⟨(-495468225931031 : ℚ) / 576460752303423488, (-901345337612419 : ℚ) / 1152921504606846976⟩, ⟨(-525855464059327 : ℚ) / 576460752303423488, (-30110530815679 : ℚ) / 36028797018963968⟩], ![⟨(-363889304952951 : ℚ) / 576460752303423488, (-311325997439445 : ℚ) / 576460752303423488⟩, ⟨(-3832097945817263 : ℚ) / 1152921504606846976, (-3469587939594733 : ℚ) / 1152921504606846976⟩, ⟨(-1974793883699119 : ℚ) / 576460752303423488, (-1798538592843319 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg2Trace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
