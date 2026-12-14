/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState55
import ABCFlow.Leg3Data.Q0TangentState54
import ABCFlow.Leg3Trace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(18234186394999 : ℚ) / 72057594037927936, (337176605614705 : ℚ) / 1152921504606846976⟩, ⟨(-17563546461763 : ℚ) / 72057594037927936, (-29829073441871 : ℚ) / 144115188075855872⟩, ⟨(55014555556349 : ℚ) / 288230376151711744, (32035366464587 : ℚ) / 144115188075855872⟩], ![⟨(1786238044601385 : ℚ) / 1152921504606846976, (2075698260399295 : ℚ) / 1152921504606846976⟩, ⟨(-544155373270365 : ℚ) / 288230376151711744, (-957646322730071 : ℚ) / 576460752303423488⟩, ⟨(1158059145755069 : ℚ) / 1152921504606846976, (1432237748815107 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg3Trace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
