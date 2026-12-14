/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState119
import ABCFlow.Leg3Data.Q0TangentState118
import ABCFlow.Leg3Trace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(143163037081863 : ℚ) / 1152921504606846976, (21319855062791 : ℚ) / 144115188075855872⟩, ⟨(-21752810575167 : ℚ) / 1152921504606846976, (3991517577335 : ℚ) / 288230376151711744⟩, ⟨(-268914834225289 : ℚ) / 1152921504606846976, (-125674408473113 : ℚ) / 576460752303423488⟩], ![⟨(720246879322929 : ℚ) / 1152921504606846976, (859865576869427 : ℚ) / 1152921504606846976⟩, ⟨(10428235283169 : ℚ) / 1152921504606846976, (195332040239745 : ℚ) / 1152921504606846976⟩, ⟨(-1242978514940839 : ℚ) / 1152921504606846976, (-1128868197936735 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg3Trace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
