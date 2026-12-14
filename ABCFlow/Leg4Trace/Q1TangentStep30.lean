/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState31
import ABCFlow.Leg4Data.Q1TangentState30
import ABCFlow.Leg4Trace.Q1Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(3663993839533 : ℚ) / 576460752303423488, (2099692511355 : ℚ) / 288230376151711744⟩, ⟨(-2717976185867 : ℚ) / 1152921504606846976, (-67166961867 : ℚ) / 36028797018963968⟩, ⟨(2927975136523 : ℚ) / 576460752303423488, (3271761279401 : ℚ) / 576460752303423488⟩], ![⟨(4671394118581 : ℚ) / 1152921504606846976, (12655733270415 : ℚ) / 1152921504606846976⟩, ⟨(-757687337980023 : ℚ) / 1152921504606846976, (-92715899909313 : ℚ) / 144115188075855872⟩, ⟨(-174198977864429 : ℚ) / 288230376151711744, (-171433371532291 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg4Trace.Q1.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
