/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState104
import ABCFlow.Leg4Data.Q2TangentState103
import ABCFlow.Leg4Trace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-97633543569693 : ℚ) / 576460752303423488, (-166502659061043 : ℚ) / 1152921504606846976⟩, ⟨(-989515856312197 : ℚ) / 1152921504606846976, (-885284762548993 : ℚ) / 1152921504606846976⟩, ⟨(-1054578014497505 : ℚ) / 1152921504606846976, (-949822230915355 : ℚ) / 1152921504606846976⟩], ![⟨(-594045200103563 : ℚ) / 1152921504606846976, (-120509217693423 : ℚ) / 288230376151711744⟩, ⟨(-3445638004472269 : ℚ) / 1152921504606846976, (-3063107484986379 : ℚ) / 1152921504606846976⟩, ⟨(-894148468758293 : ℚ) / 288230376151711744, (-399576194559245 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg4Trace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
