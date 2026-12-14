/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState20
import ABCFlow.Leg4Data.Q0TangentState19
import ABCFlow.Leg4Trace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1793687729777 : ℚ) / 1152921504606846976, (1020175603759 : ℚ) / 576460752303423488⟩, ⟨(-74438074967 : ℚ) / 288230376151711744, (-262586286291 : ℚ) / 1152921504606846976⟩, ⟨(987278786957 : ℚ) / 576460752303423488, (1082216267717 : ℚ) / 576460752303423488⟩], ![⟨(-86807195156583 : ℚ) / 1152921504606846976, (-18520311037307 : ℚ) / 288230376151711744⟩, ⟨(-513387756856495 : ℚ) / 1152921504606846976, (-485699903922031 : ℚ) / 1152921504606846976⟩, ⟨(-120319908309283 : ℚ) / 288230376151711744, (-28369360087441 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg4Trace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
