/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState73
import ABCFlow.N0ReturnData.Q3TangentState72
import ABCFlow.N0ReturnTrace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(62560790889731 : ℚ) / 288230376151711744, (286073314533091 : ℚ) / 1152921504606846976⟩, ⟨(-35375478537025 : ℚ) / 144115188075855872, (-125402378189463 : ℚ) / 576460752303423488⟩, ⟨(1266742492079 : ℚ) / 144115188075855872, (57993378895695 : ℚ) / 1152921504606846976⟩], ![⟨(570812434548351 : ℚ) / 576460752303423488, (170026946959115 : ℚ) / 144115188075855872⟩, ⟨(-1625042848612765 : ℚ) / 1152921504606846976, (-704082204283121 : ℚ) / 576460752303423488⟩, ⟨(490416630676477 : ℚ) / 1152921504606846976, (184436870879701 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.N0ReturnTrace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
