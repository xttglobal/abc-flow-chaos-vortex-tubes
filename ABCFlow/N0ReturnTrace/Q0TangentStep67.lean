/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState68
import ABCFlow.N0ReturnData.Q0TangentState67
import ABCFlow.N0ReturnTrace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(224669220907375 : ℚ) / 576460752303423488, (253400543695613 : ℚ) / 576460752303423488⟩, ⟨(-30496737233643 : ℚ) / 72057594037927936, (-217144826150985 : ℚ) / 576460752303423488⟩, ⟨(16409334123501 : ℚ) / 72057594037927936, (162488390863799 : ℚ) / 576460752303423488⟩], ![⟨(578632746257779 : ℚ) / 288230376151711744, (1330272197844187 : ℚ) / 576460752303423488⟩, ⟨(-365184656908327 : ℚ) / 144115188075855872, (-2581539977497533 : ℚ) / 1152921504606846976⟩, ⟨(1788727417309701 : ℚ) / 1152921504606846976, (529989753549019 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.N0ReturnTrace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
