/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState128
import ABCFlow.N0ReturnData.Q3TangentState127
import ABCFlow.N0ReturnTrace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(149614808052935 : ℚ) / 288230376151711744, (76729585661095 : ℚ) / 144115188075855872⟩, ⟨(463179364053643 : ℚ) / 1152921504606846976, (29783236915391 : ℚ) / 72057594037927936⟩, ⟨(-688860540141705 : ℚ) / 1152921504606846976, (-672541450859257 : ℚ) / 1152921504606846976⟩], ![⟨(2628994064048113 : ℚ) / 1152921504606846976, (681867482492009 : ℚ) / 288230376151711744⟩, ⟨(2135101098853555 : ℚ) / 1152921504606846976, (554773002456157 : ℚ) / 288230376151711744⟩, ⟨(-3075951880991735 : ℚ) / 1152921504606846976, (-1484934774865523 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.N0ReturnTrace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
