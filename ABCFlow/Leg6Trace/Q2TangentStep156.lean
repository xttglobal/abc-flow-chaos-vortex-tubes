/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState157
import ABCFlow.Leg6Data.Q2TangentState156
import ABCFlow.Leg6Trace.Q2Step156

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step156 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step156
  inputBox := box156
  outputBox := box157
  tubeBox := ![![⟨(349171351883395 : ℚ) / 1152921504606846976, (98375407129931 : ℚ) / 288230376151711744⟩, ⟨(1874826810327517 : ℚ) / 1152921504606846976, (996782597043487 : ℚ) / 576460752303423488⟩, ⟨(243019160717797 : ℚ) / 144115188075855872, (258589632621969 : ℚ) / 144115188075855872⟩], ![⟨(-235108809568337 : ℚ) / 288230376151711744, (-53085673682891 : ℚ) / 72057594037927936⟩, ⟨(-5021766661219543 : ℚ) / 1152921504606846976, (-4664055183605781 : ℚ) / 1152921504606846976⟩, ⟨(-615462276117513 : ℚ) / 144115188075855872, (-2269063546182725 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step156_accepted : step156.check = true := by
  apply step156.check_of_parts ABCFlow.Leg6Trace.Q2.step156_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
