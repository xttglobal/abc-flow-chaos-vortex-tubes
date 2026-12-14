/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState142
import ABCFlow.Leg6Data.Q1TangentState141
import ABCFlow.Leg6Trace.Q1Step141

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step141 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step141
  inputBox := box141
  outputBox := box142
  tubeBox := ![![⟨(-216373091585677 : ℚ) / 1152921504606846976, (-97966100614251 : ℚ) / 576460752303423488⟩, ⟨(375082355842425 : ℚ) / 1152921504606846976, (102431669219333 : ℚ) / 288230376151711744⟩, ⟨(100352280030931 : ℚ) / 288230376151711744, (459839963787757 : ℚ) / 1152921504606846976⟩], ![⟨(179703368938625 : ℚ) / 576460752303423488, (226132442919581 : ℚ) / 576460752303423488⟩, ⟨(-10115450096211 : ℚ) / 9007199254740992, (-1226237142043527 : ℚ) / 1152921504606846976⟩, ⟨(-797905667348549 : ℚ) / 1152921504606846976, (-153371428424315 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step141_accepted : step141.check = true := by
  apply step141.check_of_parts ABCFlow.Leg6Trace.Q1.step141_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
