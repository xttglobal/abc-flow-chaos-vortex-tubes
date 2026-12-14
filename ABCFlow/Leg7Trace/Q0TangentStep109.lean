/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState110
import ABCFlow.Leg7Data.Q0TangentState109
import ABCFlow.Leg7Trace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-26887164615877 : ℚ) / 1152921504606846976, (-328985568353 : ℚ) / 1152921504606846976⟩, ⟨(-241607373717577 : ℚ) / 576460752303423488, (-411560011572991 : ℚ) / 1152921504606846976⟩, ⟨(-272524758411629 : ℚ) / 576460752303423488, (-118401731830413 : ℚ) / 288230376151711744⟩], ![⟨(33176115724973 : ℚ) / 1152921504606846976, (32402490887069 : ℚ) / 288230376151711744⟩, ⟨(-862887069903225 : ℚ) / 576460752303423488, (-1457138942462501 : ℚ) / 1152921504606846976⟩, ⟨(-471383857559061 : ℚ) / 288230376151711744, (-1631120344493127 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg7Trace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
