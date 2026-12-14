/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState68
import ABCFlow.Leg7Data.Q3TangentState67
import ABCFlow.Leg7Trace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(583387328488627 : ℚ) / 1152921504606846976, (649659577116151 : ℚ) / 1152921504606846976⟩, ⟨(-623774150825579 : ℚ) / 1152921504606846976, (-281107325699661 : ℚ) / 576460752303423488⟩, ⟨(94440231308325 : ℚ) / 288230376151711744, (448395564109885 : ℚ) / 1152921504606846976⟩], ![⟨(1504971309559863 : ℚ) / 576460752303423488, (3403790786253757 : ℚ) / 1152921504606846976⟩, ⟨(-230256225368309 : ℚ) / 72057594037927936, (-3300064226257427 : ℚ) / 1152921504606846976⟩, ⟨(2399396773035555 : ℚ) / 1152921504606846976, (2767281339125147 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg7Trace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
