/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState125
import ABCFlow.Leg3Data.Q3TangentState124
import ABCFlow.Leg3Trace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(179718298033649 : ℚ) / 576460752303423488, (424542108152683 : ℚ) / 1152921504606846976⟩, ⟨(119652579455069 : ℚ) / 576460752303423488, (152833528771407 : ℚ) / 576460752303423488⟩, ⟨(-496166167172693 : ℚ) / 1152921504606846976, (-107961164462267 : ℚ) / 288230376151711744⟩], ![⟨(110964652395069 : ℚ) / 72057594037927936, (1060642306328409 : ℚ) / 576460752303423488⟩, ⟨(160043159917657 : ℚ) / 144115188075855872, (1627163579322409 : ℚ) / 1152921504606846976⟩, ⟨(-2471917603837903 : ℚ) / 1152921504606846976, (-2112736855017729 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg3Trace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
