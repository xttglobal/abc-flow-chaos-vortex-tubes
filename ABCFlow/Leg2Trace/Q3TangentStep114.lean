/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState115
import ABCFlow.Leg2Data.Q3TangentState114
import ABCFlow.Leg2Trace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(77913820243021 : ℚ) / 1152921504606846976, (3011322975219 : ℚ) / 36028797018963968⟩, ⟨(-152432623602649 : ℚ) / 1152921504606846976, (-58151419701113 : ℚ) / 576460752303423488⟩, ⟨(-4206906766877 : ℚ) / 18014398509481984, (-126666877357787 : ℚ) / 576460752303423488⟩], ![⟨(208430862025767 : ℚ) / 576460752303423488, (62585454776971 : ℚ) / 144115188075855872⟩, ⟨(-560599301313123 : ℚ) / 1152921504606846976, (-399258846210299 : ℚ) / 1152921504606846976⟩, ⟨(-1094272138677161 : ℚ) / 1152921504606846976, (-1038248248125817 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg2Trace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
