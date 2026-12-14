/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState58
import ABCFlow.Leg8Data.Q1TangentState57
import ABCFlow.Leg8Trace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(265866937813099 : ℚ) / 576460752303423488, (74480073573847 : ℚ) / 144115188075855872⟩, ⟨(-522882202818531 : ℚ) / 1152921504606846976, (-458817987041119 : ℚ) / 1152921504606846976⟩, ⟨(407876399963915 : ℚ) / 1152921504606846976, (459160980553631 : ℚ) / 1152921504606846976⟩], ![⟨(2734970482681839 : ℚ) / 1152921504606846976, (1538655913788227 : ℚ) / 576460752303423488⟩, ⟨(-1570177353019175 : ℚ) / 576460752303423488, (-2803464037239823 : ℚ) / 1152921504606846976⟩, ⟨(2046863693308619 : ℚ) / 1152921504606846976, (2369360361138397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg8Trace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
