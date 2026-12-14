/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState72
import ABCFlow.Leg2Data.Q2TangentState71
import ABCFlow.Leg2Trace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(260084630062241 : ℚ) / 1152921504606846976, (149320345456029 : ℚ) / 576460752303423488⟩, ⟨(-73078585970707 : ℚ) / 288230376151711744, (-256472684805639 : ℚ) / 1152921504606846976⟩, ⟨(49313481860291 : ℚ) / 1152921504606846976, (97753706107163 : ℚ) / 1152921504606846976⟩], ![⟨(655745864920891 : ℚ) / 576460752303423488, (1562282354029499 : ℚ) / 1152921504606846976⟩, ⟨(-1824143846883373 : ℚ) / 1152921504606846976, (-1572070764553803 : ℚ) / 1152921504606846976⟩, ⟨(352584637410161 : ℚ) / 576460752303423488, (122083677993341 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg2Trace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
