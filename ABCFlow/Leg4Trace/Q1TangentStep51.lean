/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState52
import ABCFlow.Leg4Data.Q1TangentState51
import ABCFlow.Leg4Trace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(1366510047571 : ℚ) / 9007199254740992, (3203676176709 : ℚ) / 18014398509481984⟩, ⟨(-160307661192333 : ℚ) / 1152921504606846976, (-8372935854987 : ℚ) / 72057594037927936⟩, ⟨(129402963707453 : ℚ) / 1152921504606846976, (19157178856971 : ℚ) / 144115188075855872⟩], ![⟨(921182694074655 : ℚ) / 1152921504606846976, (1088360108438151 : ℚ) / 1152921504606846976⟩, ⟨(-328026046766329 : ℚ) / 288230376151711744, (-1181798038433707 : ℚ) / 1152921504606846976⟩, ⟨(88307895369561 : ℚ) / 288230376151711744, (260782960094509 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg4Trace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
