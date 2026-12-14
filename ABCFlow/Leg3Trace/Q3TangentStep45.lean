/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState46
import ABCFlow.Leg3Data.Q3TangentState45
import ABCFlow.Leg3Trace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(35670094369727 : ℚ) / 576460752303423488, (41791189932091 : ℚ) / 576460752303423488⟩, ⟨(-57158245876211 : ℚ) / 1152921504606846976, (-47472488655259 : ℚ) / 1152921504606846976⟩, ⟨(24789795946413 : ℚ) / 576460752303423488, (58549413675849 : ℚ) / 1152921504606846976⟩], ![⟨(416215263431259 : ℚ) / 1152921504606846976, (246736677407821 : ℚ) / 576460752303423488⟩, ⟨(-921700151454705 : ℚ) / 1152921504606846976, (-55134614061813 : ℚ) / 72057594037927936⟩, ⟨(-118745281507169 : ℚ) / 576460752303423488, (-149690131958429 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg3Trace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
