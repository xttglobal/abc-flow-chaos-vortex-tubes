/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState23
import ABCFlow.Leg3Data.Q2TangentState22
import ABCFlow.Leg3Trace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(696467794629 : ℚ) / 288230376151711744, (3155715955259 : ℚ) / 1152921504606846976⟩, ⟨(-97982220035 : ℚ) / 288230376151711744, (-163306266777 : ℚ) / 576460752303423488⟩, ⟨(2782005652851 : ℚ) / 1152921504606846976, (3062385414307 : ℚ) / 1152921504606846976⟩], ![⟨(-13267579978293 : ℚ) / 288230376151711744, (-43352117010237 : ℚ) / 1152921504606846976⟩, ⟨(-595527328191565 : ℚ) / 1152921504606846976, (-568047121025751 : ℚ) / 1152921504606846976⟩, ⟨(-69689939755971 : ℚ) / 144115188075855872, (-265668112382729 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg3Trace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
