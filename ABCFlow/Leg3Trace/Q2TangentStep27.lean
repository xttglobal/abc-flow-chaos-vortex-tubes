/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState28
import ABCFlow.Leg3Data.Q2TangentState27
import ABCFlow.Leg3Trace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(1308667279517 : ℚ) / 288230376151711744, (2982478670251 : ℚ) / 576460752303423488⟩, ⟨(-694796187041 : ℚ) / 576460752303423488, (-1073079682219 : ℚ) / 1152921504606846976⟩, ⟨(4543759251539 : ℚ) / 1152921504606846976, (5035767286409 : ℚ) / 1152921504606846976⟩], ![⟨(-12064262822299 : ℚ) / 1152921504606846976, (-1060413556727 : ℚ) / 288230376151711744⟩, ⟨(-713226562565857 : ℚ) / 1152921504606846976, (-43168813779285 : ℚ) / 72057594037927936⟩, ⟨(-660769903467827 : ℚ) / 1152921504606846976, (-641680198339941 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg3Trace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
