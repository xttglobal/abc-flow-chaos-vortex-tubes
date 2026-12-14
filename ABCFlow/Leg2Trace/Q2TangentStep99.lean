/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState100
import ABCFlow.Leg2Data.Q2TangentState99
import ABCFlow.Leg2Trace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-227063022506367 : ℚ) / 1152921504606846976, (-209493498405285 : ℚ) / 1152921504606846976⟩, ⟨(-16575236008057 : ℚ) / 18014398509481984, (-984646115811445 : ℚ) / 1152921504606846976⟩, ⟨(-1117891662035447 : ℚ) / 1152921504606846976, (-261360759347103 : ℚ) / 288230376151711744⟩], ![⟨(-100506990900663 : ℚ) / 144115188075855872, (-718402875577991 : ℚ) / 1152921504606846976⟩, ⟨(-4115591335243575 : ℚ) / 1152921504606846976, (-475203303941079 : ℚ) / 144115188075855872⟩, ⟨(-1053570717978627 : ℚ) / 288230376151711744, (-3918887728840825 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg2Trace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
