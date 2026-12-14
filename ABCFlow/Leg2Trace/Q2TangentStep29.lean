/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState30
import ABCFlow.Leg2Data.Q2TangentState29
import ABCFlow.Leg2Trace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(1827446213219 : ℚ) / 288230376151711744, (8360819247103 : ℚ) / 1152921504606846976⟩, ⟨(-2442620561255 : ℚ) / 1152921504606846976, (-957411091853 : ℚ) / 576460752303423488⟩, ⟨(1501386451921 : ℚ) / 288230376151711744, (6687909704825 : ℚ) / 1152921504606846976⟩], ![⟨(4271162024235 : ℚ) / 1152921504606846976, (6447045502837 : ℚ) / 576460752303423488⟩, ⟨(-187036071597041 : ℚ) / 288230376151711744, (-729320337307201 : ℚ) / 1152921504606846976⟩, ⟨(-683870788420833 : ℚ) / 1152921504606846976, (-41887709092711 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg2Trace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
