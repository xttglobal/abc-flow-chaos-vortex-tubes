/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState123
import ABCFlow.N0ReturnData.Q0TangentState122
import ABCFlow.N0ReturnTrace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(153094376150209 : ℚ) / 576460752303423488, (90994086750861 : ℚ) / 288230376151711744⟩, ⟨(161180683030389 : ℚ) / 1152921504606846976, (112282945663057 : ℚ) / 576460752303423488⟩, ⟨(-449377903796635 : ℚ) / 1152921504606846976, (-196709593089055 : ℚ) / 576460752303423488⟩], ![⟨(166945571263679 : ℚ) / 144115188075855872, (1603684282002009 : ℚ) / 1152921504606846976⟩, ⟨(401683716192035 : ℚ) / 576460752303423488, (545483967089529 : ℚ) / 576460752303423488⟩, ⟨(-1947476636974427 : ℚ) / 1152921504606846976, (-833899909177351 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.N0ReturnTrace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
