/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState98
import ABCFlow.Leg6Data.Q2TangentState97
import ABCFlow.Leg6Trace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-37873515253133 : ℚ) / 1152921504606846976, (-32968314240133 : ℚ) / 1152921504606846976⟩, ⟨(-12223851408433 : ℚ) / 288230376151711744, (-22283070838741 : ℚ) / 576460752303423488⟩, ⟨(-43161903400011 : ℚ) / 576460752303423488, (-83919708317757 : ℚ) / 1152921504606846976⟩], ![⟨(56698316463905 : ℚ) / 576460752303423488, (136046190548829 : ℚ) / 1152921504606846976⟩, ⟨(-270247668948839 : ℚ) / 288230376151711744, (-537323428341399 : ℚ) / 576460752303423488⟩, ⟨(-915184888036111 : ℚ) / 1152921504606846976, (-887998404624075 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg6Trace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
