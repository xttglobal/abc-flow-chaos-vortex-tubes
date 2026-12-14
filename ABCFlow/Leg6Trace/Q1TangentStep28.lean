/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState29
import ABCFlow.Leg6Data.Q1TangentState28
import ABCFlow.Leg6Trace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(-2153566167041 : ℚ) / 1152921504606846976, (27962814381 : ℚ) / 36028797018963968⟩, ⟨(-42325856720797 : ℚ) / 1152921504606846976, (-40539585521959 : ℚ) / 1152921504606846976⟩, ⟨(-4941414231407 : ℚ) / 288230376151711744, (-18120647867217 : ℚ) / 1152921504606846976⟩], ![⟨(-153562928850159 : ℚ) / 576460752303423488, (-74117965746765 : ℚ) / 288230376151711744⟩, ⟨(523228822402635 : ℚ) / 576460752303423488, (1125340514649741 : ℚ) / 1152921504606846976⟩, ⟨(1268329323899301 : ℚ) / 1152921504606846976, (1349896840304241 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg6Trace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
