/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState64
import ABCFlow.Leg4Data.Q1TangentState63
import ABCFlow.Leg4Trace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(677156363526483 : ℚ) / 1152921504606846976, (691561971376417 : ℚ) / 1152921504606846976⟩, ⟨(-653706479716283 : ℚ) / 1152921504606846976, (-79079585945211 : ℚ) / 144115188075855872⟩, ⟨(131706924122785 : ℚ) / 288230376151711744, (539934841649653 : ℚ) / 1152921504606846976⟩], ![⟨(3652327044649177 : ℚ) / 1152921504606846976, (3733300894794399 : ℚ) / 1152921504606846976⟩, ⟨(-488801076506279 : ℚ) / 144115188075855872, (-3798912035966377 : ℚ) / 1152921504606846976⟩, ⟨(1525605880978465 : ℚ) / 576460752303423488, (3147885103164029 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg4Trace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
