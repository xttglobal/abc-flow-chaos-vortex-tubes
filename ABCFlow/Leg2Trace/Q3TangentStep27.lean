/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState28
import ABCFlow.Leg2Data.Q3TangentState27
import ABCFlow.Leg2Trace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5621314086915 : ℚ) / 1152921504606846976, (6405386105445 : ℚ) / 1152921504606846976⟩, ⟨(-1490600422253 : ℚ) / 1152921504606846976, (-17983091113 : ℚ) / 18014398509481984⟩, ⟨(2440162566097 : ℚ) / 576460752303423488, (2704282526123 : ℚ) / 576460752303423488⟩], ![⟨(-1436649008715 : ℚ) / 144115188075855872, (-1792445558059 : ℚ) / 576460752303423488⟩, ⟨(-356872400481007 : ℚ) / 576460752303423488, (-691148893575011 : ℚ) / 1152921504606846976⟩, ⟨(-165147014212663 : ℚ) / 288230376151711744, (-641514171588395 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg2Trace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
