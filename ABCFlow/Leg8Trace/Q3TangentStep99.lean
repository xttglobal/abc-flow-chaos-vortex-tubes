/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState100
import ABCFlow.Leg8Data.Q3TangentState99
import ABCFlow.Leg8Trace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-263400225802319 : ℚ) / 1152921504606846976, (-243722209725431 : ℚ) / 1152921504606846976⟩, ⟨(-1230921558510943 : ℚ) / 1152921504606846976, (-572214812811361 : ℚ) / 576460752303423488⟩, ⟨(-1296207308262755 : ℚ) / 1152921504606846976, (-607117900523907 : ℚ) / 576460752303423488⟩], ![⟨(-103019224193331 : ℚ) / 144115188075855872, (-369287392406063 : ℚ) / 576460752303423488⟩, ⟨(-2104566510743615 : ℚ) / 576460752303423488, (-3893814736153045 : ℚ) / 1152921504606846976⟩, ⟨(-2153536517555149 : ℚ) / 576460752303423488, (-4011321115640283 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg8Trace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
