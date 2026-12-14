/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState134
import ABCFlow.Leg6Data.Q3TangentState133
import ABCFlow.Leg6Trace.Q3Step133

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step133 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step133
  inputBox := box133
  outputBox := box134
  tubeBox := ![![⟨(-6816402632609 : ℚ) / 18014398509481984, (-383181911278499 : ℚ) / 1152921504606846976⟩, ⟨(371644075698895 : ℚ) / 1152921504606846976, (104217365272445 : ℚ) / 288230376151711744⟩, ⟨(-48476451435217 : ℚ) / 1152921504606846976, (12175832802435 : ℚ) / 576460752303423488⟩], ![⟨(317057619277737 : ℚ) / 288230376151711744, (385821215865507 : ℚ) / 288230376151711744⟩, ⟨(-985011561220027 : ℚ) / 576460752303423488, (-106215709378991 : ℚ) / 72057594037927936⟩, ⟨(652256436580263 : ℚ) / 1152921504606846976, (236404521504093 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step133_accepted : step133.check = true := by
  apply step133.check_of_parts ABCFlow.Leg6Trace.Q3.step133_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
