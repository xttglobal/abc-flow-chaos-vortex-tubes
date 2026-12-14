/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState61
import ABCFlow.Leg3Data.Q0TangentState60
import ABCFlow.Leg3Trace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(283388160745905 : ℚ) / 576460752303423488, (304026298355953 : ℚ) / 576460752303423488⟩, ⟨(-558296150390927 : ℚ) / 1152921504606846976, (-256784680153943 : ℚ) / 576460752303423488⟩, ⟨(437745942789051 : ℚ) / 1152921504606846976, (14686017640267 : ℚ) / 36028797018963968⟩], ![⟨(3504044652028969 : ℚ) / 1152921504606846976, (1884256828782207 : ℚ) / 576460752303423488⟩, ⟨(-3882990760066403 : ℚ) / 1152921504606846976, (-3600658492607319 : ℚ) / 1152921504606846976⟩, ⟨(2811529468628799 : ℚ) / 1152921504606846976, (3070375944533205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg3Trace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
