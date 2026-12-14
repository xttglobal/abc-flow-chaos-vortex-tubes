/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState106
import ABCFlow.Leg6Data.Q0TangentState105
import ABCFlow.Leg6Trace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-15516692478237 : ℚ) / 144115188075855872, (-105977332629223 : ℚ) / 1152921504606846976⟩, ⟨(8214856866703 : ℚ) / 576460752303423488, (32511906024575 : ℚ) / 1152921504606846976⟩, ⟨(-130145095886249 : ℚ) / 1152921504606846976, (-119772898308119 : ℚ) / 1152921504606846976⟩], ![⟨(214459714007651 : ℚ) / 576460752303423488, (509733636877237 : ℚ) / 1152921504606846976⟩, ⟨(-1163554915333035 : ℚ) / 1152921504606846976, (-1128362488086171 : ℚ) / 1152921504606846976⟩, ⟨(-486338982654901 : ℚ) / 1152921504606846976, (-384933634211963 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg6Trace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
