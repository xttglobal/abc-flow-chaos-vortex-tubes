/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState19
import ABCFlow.N0ReturnData.Q2TangentState18
import ABCFlow.N0ReturnTrace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(963638887177 : ℚ) / 576460752303423488, (2201642434399 : ℚ) / 1152921504606846976⟩, ⟨(-25019397689 : ℚ) / 72057594037927936, (-83612011393 : ℚ) / 288230376151711744⟩, ⟨(277842934531 : ℚ) / 144115188075855872, (303732576559 : ℚ) / 144115188075855872⟩], ![⟨(-98013895231763 : ℚ) / 1152921504606846976, (-10451701383493 : ℚ) / 144115188075855872⟩, ⟨(-486231027243445 : ℚ) / 1152921504606846976, (-229297036816427 : ℚ) / 576460752303423488⟩, ⟨(-113139068921787 : ℚ) / 288230376151711744, (-425224709244007 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.N0ReturnTrace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
