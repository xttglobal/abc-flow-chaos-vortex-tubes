/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState183
import ABCFlow.Leg6Data.Q3TangentState182
import ABCFlow.Leg6Trace.Q3Step182

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step182 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step182
  inputBox := box182
  outputBox := box183
  tubeBox := ![![⟨(-217220941005757 : ℚ) / 576460752303423488, (-349544062768683 : ℚ) / 1152921504606846976⟩, ⟨(-200208902973789 : ℚ) / 1152921504606846976, (-109312789850271 : ℚ) / 1152921504606846976⟩, ⟨(480530432788733 : ℚ) / 1152921504606846976, (69931003488937 : ℚ) / 144115188075855872⟩], ![⟨(1142868345321037 : ℚ) / 1152921504606846976, (182633632783009 : ℚ) / 144115188075855872⟩, ⟨(225999042673311 : ℚ) / 576460752303423488, (6065338455881 : ℚ) / 9007199254740992⟩, ⟨(-1731228277182913 : ℚ) / 1152921504606846976, (-174789065658829 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step182_accepted : step182.check = true := by
  apply step182.check_of_parts ABCFlow.Leg6Trace.Q3.step182_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
