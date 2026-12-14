/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState130
import ABCFlow.Leg4Data.Q3TangentState129
import ABCFlow.Leg4Trace.Q3Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(39152917698271 : ℚ) / 72057594037927936, (321120353637571 : ℚ) / 576460752303423488⟩, ⟨(61081661442411 : ℚ) / 144115188075855872, (502469151621663 : ℚ) / 1152921504606846976⟩, ⟨(-362283608518831 : ℚ) / 576460752303423488, (-707715938572471 : ℚ) / 1152921504606846976⟩], ![⟨(2566083529309927 : ℚ) / 1152921504606846976, (2672373879700409 : ℚ) / 1152921504606846976⟩, ⟨(2087104193180967 : ℚ) / 1152921504606846976, (2177874858900843 : ℚ) / 1152921504606846976⟩, ⟨(-3026925062100151 : ℚ) / 1152921504606846976, (-2911609784759881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg4Trace.Q3.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
