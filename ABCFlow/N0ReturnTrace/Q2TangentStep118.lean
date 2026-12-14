/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState119
import ABCFlow.N0ReturnData.Q2TangentState118
import ABCFlow.N0ReturnTrace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(164936634305951 : ℚ) / 1152921504606846976, (196907403054741 : ℚ) / 1152921504606846976⟩, ⟨(-9926869808219 : ℚ) / 576460752303423488, (11728070490413 : ℚ) / 576460752303423488⟩, ⟨(-306398243225525 : ℚ) / 1152921504606846976, (-142528552746359 : ℚ) / 576460752303423488⟩], ![⟨(46347940510519 : ℚ) / 72057594037927936, (887655040692245 : ℚ) / 1152921504606846976⟩, ⟨(30916286075537 : ℚ) / 1152921504606846976, (221231637990843 : ℚ) / 1152921504606846976⟩, ⟨(-317529989597649 : ℚ) / 288230376151711744, (-1147988946015507 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.N0ReturnTrace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
