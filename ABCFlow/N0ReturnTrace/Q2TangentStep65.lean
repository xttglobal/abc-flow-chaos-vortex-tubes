/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState66
import ABCFlow.N0ReturnData.Q2TangentState65
import ABCFlow.N0ReturnTrace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(69893496410171 : ℚ) / 144115188075855872, (76747044590421 : ℚ) / 144115188075855872⟩, ⟨(-586248490698573 : ℚ) / 1152921504606846976, (-134141324905247 : ℚ) / 288230376151711744⟩, ⟨(47779170739713 : ℚ) / 144115188075855872, (109977104934515 : ℚ) / 288230376151711744⟩], ![⟨(744836819152789 : ℚ) / 288230376151711744, (1656794813809767 : ℚ) / 576460752303423488⟩, ⟨(-3553747438908201 : ℚ) / 1152921504606846976, (-3234755388162093 : ℚ) / 1152921504606846976⟩, ⟨(2422012846347253 : ℚ) / 1152921504606846976, (2724602478939155 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.N0ReturnTrace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
