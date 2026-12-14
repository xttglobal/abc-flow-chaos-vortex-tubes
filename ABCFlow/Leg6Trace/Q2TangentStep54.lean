/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState55
import ABCFlow.Leg6Data.Q2TangentState54
import ABCFlow.Leg6Trace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(-25553641911677 : ℚ) / 1152921504606846976, (-18940304334131 : ℚ) / 1152921504606846976⟩, ⟨(-3437954528369 : ℚ) / 72057594037927936, (-12049600439625 : ℚ) / 288230376151711744⟩, ⟨(38737883164063 : ℚ) / 1152921504606846976, (44398130770387 : ℚ) / 1152921504606846976⟩], ![⟨(-136615005526879 : ℚ) / 1152921504606846976, (-36564846301793 : ℚ) / 576460752303423488⟩, ⟨(-477346830038179 : ℚ) / 1152921504606846976, (-198284548839085 : ℚ) / 576460752303423488⟩, ⟨(570954739651051 : ℚ) / 1152921504606846976, (305618428490561 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg6Trace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
