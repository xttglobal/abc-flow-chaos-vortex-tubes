/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState52
import ABCFlow.Leg2Data.Q0TangentState51
import ABCFlow.Leg2Trace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(99047000726861 : ℚ) / 576460752303423488, (231565939098879 : ℚ) / 1152921504606846976⟩, ⟨(-182123040730627 : ℚ) / 1152921504606846976, (-152550023050535 : ℚ) / 1152921504606846976⟩, ⟨(72691473328539 : ℚ) / 576460752303423488, (171566632660431 : ℚ) / 1152921504606846976⟩], ![⟨(568154872963995 : ℚ) / 576460752303423488, (1337399932793075 : ℚ) / 1152921504606846976⟩, ⟨(-1529386940086003 : ℚ) / 1152921504606846976, (-341474799214661 : ℚ) / 288230376151711744⟩, ⟨(261236269234691 : ℚ) / 576460752303423488, (718745351770767 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg2Trace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
