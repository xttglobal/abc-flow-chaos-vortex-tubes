/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState66
import ABCFlow.N0ReturnData.Q1TangentState65
import ABCFlow.N0ReturnTrace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(558161849826997 : ℚ) / 1152921504606846976, (612985562652205 : ℚ) / 1152921504606846976⟩, ⟨(-585328711068679 : ℚ) / 1152921504606846976, (-133908680305663 : ℚ) / 288230376151711744⟩, ⟨(381369756059931 : ℚ) / 1152921504606846976, (219523455800935 : ℚ) / 576460752303423488⟩], ![⟨(2966063701549883 : ℚ) / 1152921504606846976, (3299496881059901 : ℚ) / 1152921504606846976⟩, ⟨(-1770023752899753 : ℚ) / 576460752303423488, (-3221701646180283 : ℚ) / 1152921504606846976⟩, ⟨(2411947434960035 : ℚ) / 1152921504606846976, (339223494061927 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.N0ReturnTrace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
