/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState28
import ABCFlow.N0ReturnData.Q3TangentState27
import ABCFlow.N0ReturnTrace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(6041156641871 : ℚ) / 1152921504606846976, (6883710913425 : ℚ) / 1152921504606846976⟩, ⟨(-200183959235 : ℚ) / 144115188075855872, (-618273959671 : ℚ) / 576460752303423488⟩, ⟨(5244918017501 : ℚ) / 1152921504606846976, (1453142999059 : ℚ) / 288230376151711744⟩], ![⟨(-11438213264529 : ℚ) / 1152921504606846976, (-880461536519 : ℚ) / 288230376151711744⟩, ⟨(-356988168516427 : ℚ) / 576460752303423488, (-691354736613859 : ℚ) / 1152921504606846976⟩, ⟨(-330383764595667 : ℚ) / 576460752303423488, (-320838430241397 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.N0ReturnTrace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
