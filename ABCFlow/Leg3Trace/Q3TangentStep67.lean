/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState68
import ABCFlow.Leg3Data.Q3TangentState67
import ABCFlow.Leg3Trace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(25236796966211 : ℚ) / 72057594037927936, (454491269505843 : ℚ) / 1152921504606846976⟩, ⟨(-437900125710753 : ℚ) / 1152921504606846976, (-97556686172207 : ℚ) / 288230376151711744⟩, ⟨(240384764728783 : ℚ) / 1152921504606846976, (295682097132925 : ℚ) / 1152921504606846976⟩], ![⟨(2377566613887841 : ℚ) / 1152921504606846976, (1362768818594329 : ℚ) / 576460752303423488⟩, ⟨(-2985528720868483 : ℚ) / 1152921504606846976, (-660417166698995 : ℚ) / 288230376151711744⟩, ⟨(923658436438061 : ℚ) / 576460752303423488, (2182015475142827 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg3Trace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
