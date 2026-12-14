/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState86
import ABCFlow.Leg8Data.Q2TangentState85
import ABCFlow.Leg8Trace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(53866264516715 : ℚ) / 1152921504606846976, (75004435503271 : ℚ) / 1152921504606846976⟩, ⟨(-56928758658543 : ℚ) / 144115188075855872, (-401340356902583 : ℚ) / 1152921504606846976⟩, ⟨(-127799712062351 : ℚ) / 288230376151711744, (-455073950508577 : ℚ) / 1152921504606846976⟩], ![⟨(800909312495 : ℚ) / 9007199254740992, (178505549540595 : ℚ) / 1152921504606846976⟩, ⟨(-820596098658475 : ℚ) / 576460752303423488, (-1460822432919783 : ℚ) / 1152921504606846976⟩, ⟨(-789893617740187 : ℚ) / 576460752303423488, (-1373267353498173 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg8Trace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
