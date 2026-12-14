/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState118
import ABCFlow.Leg3Data.Q3TangentState117
import ABCFlow.Leg3Trace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(122091316030333 : ℚ) / 1152921504606846976, (145978040670783 : ℚ) / 1152921504606846976⟩, ⟨(-55763366782493 : ℚ) / 1152921504606846976, (-9917972110423 : ℚ) / 576460752303423488⟩, ⟨(-63767251112501 : ℚ) / 288230376151711744, (-15249065469347 : ℚ) / 72057594037927936⟩], ![⟨(629462198345925 : ℚ) / 1152921504606846976, (750941395724969 : ℚ) / 1152921504606846976⟩, ⟨(-151994096688745 : ℚ) / 1152921504606846976, (25210134115261 : ℚ) / 1152921504606846976⟩, ⟨(-146219547864307 : ℚ) / 144115188075855872, (-271829821139741 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg3Trace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
