/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState101
import ABCFlow.Leg2Data.Q3TangentState100
import ABCFlow.Leg2Trace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-211945309935797 : ℚ) / 1152921504606846976, (-188590622988263 : ℚ) / 1152921504606846976⟩, ⟨(-497088421537099 : ℚ) / 576460752303423488, (-904548105110527 : ℚ) / 1152921504606846976⟩, ⟨(-1055001001139291 : ℚ) / 1152921504606846976, (-483415010032027 : ℚ) / 576460752303423488⟩], ![⟨(-737087651706145 : ℚ) / 1152921504606846976, (-315628186947853 : ℚ) / 576460752303423488⟩, ⟨(-3875211243616989 : ℚ) / 1152921504606846976, (-438708603496301 : ℚ) / 144115188075855872⟩, ⟨(-3994412978455879 : ℚ) / 1152921504606846976, (-3639062598571205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg2Trace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
