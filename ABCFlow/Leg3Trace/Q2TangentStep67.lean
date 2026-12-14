/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState68
import ABCFlow.Leg3Data.Q2TangentState67
import ABCFlow.Leg3Trace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(402991441653083 : ℚ) / 1152921504606846976, (56706399592949 : ℚ) / 144115188075855872⟩, ⟨(-218542584455481 : ℚ) / 576460752303423488, (-12171064332975 : ℚ) / 36028797018963968⟩, ⟨(239694203978661 : ℚ) / 1152921504606846976, (294930117542887 : ℚ) / 1152921504606846976⟩], ![⟨(1183028050680591 : ℚ) / 576460752303423488, (2712915448542097 : ℚ) / 1152921504606846976⟩, ⟨(-1486469374478087 : ℚ) / 576460752303423488, (-2630273165835517 : ℚ) / 1152921504606846976⟩, ⟨(1839084032060259 : ℚ) / 1152921504606846976, (543131942412839 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg3Trace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
