/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState38
import ABCFlow.Leg3Data.Q1TangentState37
import ABCFlow.Leg3Trace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(20968091554943 : ℚ) / 1152921504606846976, (6084414203397 : ℚ) / 288230376151711744⟩, ⟨(-12605333678747 : ℚ) / 1152921504606846976, (-2583475299575 : ℚ) / 288230376151711744⟩, ⟨(3657712764693 : ℚ) / 288230376151711744, (8413687921277 : ℚ) / 576460752303423488⟩], ![⟨(101724018472113 : ℚ) / 1152921504606846976, (61641354634153 : ℚ) / 576460752303423488⟩, ⟨(-800737559313287 : ℚ) / 1152921504606846976, (-199390448045477 : ℚ) / 288230376151711744⟩, ⟨(-158660201754359 : ℚ) / 288230376151711744, (-303719191116103 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg3Trace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
