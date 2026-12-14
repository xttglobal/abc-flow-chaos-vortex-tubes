/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState65
import ABCFlow.Leg4Data.Q1TangentState64
import ABCFlow.Leg4Trace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(653274651903921 : ℚ) / 1152921504606846976, (682197601303389 : ℚ) / 1152921504606846976⟩, ⟨(-161093840038387 : ℚ) / 288230376151711744, (-311301221449139 : ℚ) / 576460752303423488⟩, ⟨(497603373921337 : ℚ) / 1152921504606846976, (264495882255805 : ℚ) / 576460752303423488⟩], ![⟨(218466797824197 : ℚ) / 72057594037927936, (920084185727293 : ℚ) / 288230376151711744⟩, ⟨(-3856607901339463 : ℚ) / 1152921504606846976, (-1850862041001955 : ℚ) / 576460752303423488⟩, ⟨(737323440466489 : ℚ) / 288230376151711744, (1548842297222607 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg4Trace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
