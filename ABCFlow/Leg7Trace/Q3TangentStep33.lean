/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState34
import ABCFlow.Leg7Data.Q3TangentState33
import ABCFlow.Leg7Trace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(1650489913125 : ℚ) / 144115188075855872, (7593813142445 : ℚ) / 576460752303423488⟩, ⟨(-5995157017557 : ℚ) / 1152921504606846976, (-1209085682559 : ℚ) / 288230376151711744⟩, ⟨(4922702116049 : ℚ) / 576460752303423488, (11090832279815 : ℚ) / 1152921504606846976⟩], ![⟨(39643853203331 : ℚ) / 1152921504606846976, (51558927930315 : ℚ) / 1152921504606846976⟩, ⟨(-214426103505819 : ℚ) / 288230376151711744, (-210905296427325 : ℚ) / 288230376151711744⟩, ⟨(-760664723821367 : ℚ) / 1152921504606846976, (-189239996165331 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg7Trace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
