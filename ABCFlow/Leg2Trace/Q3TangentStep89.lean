/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState90
import ABCFlow.Leg2Data.Q3TangentState89
import ABCFlow.Leg2Trace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-54061055320481 : ℚ) / 1152921504606846976, (-12057989170133 : ℚ) / 576460752303423488⟩, ⟨(-334022952468253 : ℚ) / 576460752303423488, (-587271084622025 : ℚ) / 1152921504606846976⟩, ⟨(-353411700235911 : ℚ) / 576460752303423488, (-630230916808915 : ℚ) / 1152921504606846976⟩], ![⟨(-67450245052903 : ℚ) / 288230376151711744, (-40354307429369 : ℚ) / 288230376151711744⟩, ⟨(-2649270236749285 : ℚ) / 1152921504606846976, (-1165619335348635 : ℚ) / 576460752303423488⟩, ⟨(-2608386035156467 : ℚ) / 1152921504606846976, (-286742577205205 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg2Trace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
