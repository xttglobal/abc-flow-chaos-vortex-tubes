/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState34
import ABCFlow.Leg4Data.Q3TangentState33
import ABCFlow.Leg4Trace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(1384599044825 : ℚ) / 144115188075855872, (3192095868655 : ℚ) / 288230376151711744⟩, ⟨(-5258124786891 : ℚ) / 1152921504606846976, (-1060027665279 : ℚ) / 288230376151711744⟩, ⟨(4122206166543 : ℚ) / 576460752303423488, (291160343157 : ℚ) / 36028797018963968⟩], ![⟨(7643518166923 : ℚ) / 288230376151711744, (20595017667203 : ℚ) / 576460752303423488⟩, ⟨(-783085064498161 : ℚ) / 1152921504606846976, (-774350561055465 : ℚ) / 1152921504606846976⟩, ⟨(-698272673894995 : ℚ) / 1152921504606846976, (-21648677356077 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg4Trace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
