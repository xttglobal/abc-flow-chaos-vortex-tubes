/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState68
import ABCFlow.Leg4Data.Q1TangentState67
import ABCFlow.Leg4Trace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(508236381507059 : ℚ) / 1152921504606846976, (566173821497783 : ℚ) / 1152921504606846976⟩, ⟨(-68300510806453 : ℚ) / 144115188075855872, (-492410049370863 : ℚ) / 1152921504606846976⟩, ⟨(171501586084461 : ℚ) / 576460752303423488, (404626192495423 : ℚ) / 1152921504606846976⟩], ![⟨(2645556941030803 : ℚ) / 1152921504606846976, (1495832562535177 : ℚ) / 576460752303423488⟩, ⟨(-1616391801909823 : ℚ) / 576460752303423488, (-45216787259607 : ℚ) / 18014398509481984⟩, ⟨(2170642372146117 : ℚ) / 1152921504606846976, (1247808600144223 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg4Trace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
