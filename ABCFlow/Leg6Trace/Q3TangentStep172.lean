/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState173
import ABCFlow.Leg6Data.Q3TangentState172
import ABCFlow.Leg6Trace.Q3Step172

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step172 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step172
  inputBox := box172
  outputBox := box173
  tubeBox := ![![⟨(-18550016103747 : ℚ) / 288230376151711744, (-11101842535221 : ℚ) / 288230376151711744⟩, ⟨(375048918438847 : ℚ) / 1152921504606846976, (450197544884723 : ℚ) / 1152921504606846976⟩, ⟨(239295530259751 : ℚ) / 576460752303423488, (543779032270647 : ℚ) / 1152921504606846976⟩], ![⟨(10116671331561 : ℚ) / 36028797018963968, (50979700458727 : ℚ) / 144115188075855872⟩, ⟨(-295049401637501 : ℚ) / 288230376151711744, (-239166267787147 : ℚ) / 288230376151711744⟩, ⟨(-1328421890504685 : ℚ) / 1152921504606846976, (-576734198799105 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step172_accepted : step172.check = true := by
  apply step172.check_of_parts ABCFlow.Leg6Trace.Q3.step172_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
