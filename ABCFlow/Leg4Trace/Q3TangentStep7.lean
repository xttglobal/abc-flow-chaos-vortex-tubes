/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState8
import ABCFlow.Leg4Data.Q3TangentState7
import ABCFlow.Leg4Trace.Q3Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-150633063603 : ℚ) / 576460752303423488, (-40927804941 : ℚ) / 288230376151711744⟩, ⟨(-1514126359207 : ℚ) / 1152921504606846976, (-701977706225 : ℚ) / 576460752303423488⟩, ⟨(486370013563 : ℚ) / 576460752303423488, (521801177325 : ℚ) / 576460752303423488⟩], ![⟨(-41651439297063 : ℚ) / 144115188075855872, (-310782058882241 : ℚ) / 1152921504606846976⟩, ⟨(-177498499761085 : ℚ) / 1152921504606846976, (-137163441169547 : ℚ) / 1152921504606846976⟩, ⟨(-147402701069959 : ℚ) / 1152921504606846976, (-120574057814589 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg4Trace.Q3.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
