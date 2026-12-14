/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState37
import ABCFlow.Leg2Data.Q2TangentState36
import ABCFlow.Leg2Trace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(19435704440041 : ℚ) / 1152921504606846976, (2815244847343 : ℚ) / 144115188075855872⟩, ⟨(-2775071496797 : ℚ) / 288230376151711744, (-2267411350049 : ℚ) / 288230376151711744⟩, ⟨(6862534182065 : ℚ) / 576460752303423488, (15713428084889 : ℚ) / 1152921504606846976⟩], ![⟨(85604424022397 : ℚ) / 1152921504606846976, (52286735292129 : ℚ) / 576460752303423488⟩, ⟨(-801172544163663 : ℚ) / 1152921504606846976, (-199177260357619 : ℚ) / 288230376151711744⟩, ⟨(-655025639856073 : ℚ) / 1152921504606846976, (-158258034084873 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg2Trace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
