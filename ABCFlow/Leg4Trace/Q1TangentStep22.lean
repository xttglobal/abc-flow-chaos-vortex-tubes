/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState23
import ABCFlow.Leg4Data.Q1TangentState22
import ABCFlow.Leg4Trace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(2621503070395 : ℚ) / 1152921504606846976, (1484925805239 : ℚ) / 576460752303423488⟩, ⟨(-375556742927 : ℚ) / 1152921504606846976, (-313649939961 : ℚ) / 1152921504606846976⟩, ⟨(653023021159 : ℚ) / 288230376151711744, (359491241777 : ℚ) / 144115188075855872⟩], ![⟨(-13865806328887 : ℚ) / 288230376151711744, (-11511692209151 : ℚ) / 288230376151711744⟩, ⟨(-297483347269879 : ℚ) / 576460752303423488, (-567583130219849 : ℚ) / 1152921504606846976⟩, ⟨(-279943246505389 : ℚ) / 576460752303423488, (-33344246584679 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg4Trace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
