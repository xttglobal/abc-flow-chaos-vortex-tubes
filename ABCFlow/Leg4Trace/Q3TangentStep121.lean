/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState122
import ABCFlow.Leg4Data.Q3TangentState121
import ABCFlow.Leg4Trace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(52824463060309 : ℚ) / 288230376151711744, (63032618034367 : ℚ) / 288230376151711744⟩, ⟨(145170519125 : ℚ) / 4503599627370496, (88315514054017 : ℚ) / 1152921504606846976⟩, ⟨(-358291341342935 : ℚ) / 1152921504606846976, (-162368261089495 : ℚ) / 576460752303423488⟩], ![⟨(438409976817771 : ℚ) / 576460752303423488, (132286409822679 : ℚ) / 144115188075855872⟩, ⟨(7677049058969 : ℚ) / 36028797018963968, (462176090914263 : ℚ) / 1152921504606846976⟩, ⟨(-1432507887905639 : ℚ) / 1152921504606846976, (-315153720854571 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg4Trace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
