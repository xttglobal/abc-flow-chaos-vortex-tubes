/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState31
import ABCFlow.N0ReturnData.Q1TangentState30
import ABCFlow.N0ReturnTrace.Q1Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(1123071737011 : ℚ) / 144115188075855872, (10296466593331 : ℚ) / 1152921504606846976⟩, ⟨(-3321094291277 : ℚ) / 1152921504606846976, (-163998014923 : ℚ) / 72057594037927936⟩, ⟨(7187039235941 : ℚ) / 1152921504606846976, (8027943992407 : ℚ) / 1152921504606846976⟩], ![⟨(6363653949457 : ℚ) / 576460752303423488, (22000581606631 : ℚ) / 1152921504606846976⟩, ⟨(-380980191115539 : ℚ) / 576460752303423488, (-745296533963821 : ℚ) / 1152921504606846976⟩, ⟨(-345124168100797 : ℚ) / 576460752303423488, (-679844599474125 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.N0ReturnTrace.Q1.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
