/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState71
import ABCFlow.Leg6Data.Q3TangentState70
import ABCFlow.Leg6Trace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(-785343467099 : ℚ) / 9007199254740992, (-1391040967193 : ℚ) / 18014398509481984⟩, ⟨(-63079978578465 : ℚ) / 576460752303423488, (-7166013714001 : ℚ) / 72057594037927936⟩, ⟨(30517100518741 : ℚ) / 576460752303423488, (75007141206613 : ℚ) / 1152921504606846976⟩], ![⟨(-440205792937903 : ℚ) / 576460752303423488, (-386183734894443 : ℚ) / 576460752303423488⟩, ⟨(-666270330499853 : ℚ) / 576460752303423488, (-1230355525757705 : ℚ) / 1152921504606846976⟩, ⟨(131351193023699 : ℚ) / 288230376151711744, (338690662891001 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg6Trace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
