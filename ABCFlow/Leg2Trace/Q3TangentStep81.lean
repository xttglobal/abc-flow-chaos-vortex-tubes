/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState82
import ABCFlow.Leg2Data.Q3TangentState81
import ABCFlow.Leg2Trace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(104476531448783 : ℚ) / 1152921504606846976, (58180479900427 : ℚ) / 576460752303423488⟩, ⟨(-253144366103945 : ℚ) / 1152921504606846976, (-115766673850623 : ℚ) / 576460752303423488⟩, ⟨(-70076974208783 : ℚ) / 288230376151711744, (-123119814157245 : ℚ) / 576460752303423488⟩], ![⟨(174453095769761 : ℚ) / 576460752303423488, (25832698550337 : ℚ) / 72057594037927936⟩, ⟨(-1131272778748025 : ℚ) / 1152921504606846976, (-265343230639073 : ℚ) / 288230376151711744⟩, ⟨(-898978297453859 : ℚ) / 1152921504606846976, (-748066116737731 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg2Trace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
