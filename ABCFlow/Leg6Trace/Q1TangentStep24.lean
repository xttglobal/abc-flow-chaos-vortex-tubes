/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState25
import ABCFlow.Leg6Data.Q1TangentState24
import ABCFlow.Leg6Trace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(-12361855278665 : ℚ) / 1152921504606846976, (-10230014440063 : ℚ) / 1152921504606846976⟩, ⟨(-34926698782763 : ℚ) / 1152921504606846976, (-8177364329245 : ℚ) / 288230376151711744⟩, ⟨(-12834016427895 : ℚ) / 1152921504606846976, (-10640697168907 : ℚ) / 1152921504606846976⟩], ![⟨(-288682798288181 : ℚ) / 1152921504606846976, (-134074070726263 : ℚ) / 576460752303423488⟩, ⟨(354152482367673 : ℚ) / 576460752303423488, (801728746998197 : ℚ) / 1152921504606846976⟩, ⟨(113090926271849 : ℚ) / 144115188075855872, (504262419579335 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg6Trace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
