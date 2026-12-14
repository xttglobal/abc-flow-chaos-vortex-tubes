/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState142
import ABCFlow.Leg6Data.Q3TangentState141
import ABCFlow.Leg6Trace.Q3Step141

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step141 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step141
  inputBox := box141
  outputBox := box142
  tubeBox := ![![⟨(-216969890766619 : ℚ) / 1152921504606846976, (-196512873638571 : ℚ) / 1152921504606846976⟩, ⟨(187409764757807 : ℚ) / 576460752303423488, (102330373812169 : ℚ) / 288230376151711744⟩, ⟨(100163784937289 : ℚ) / 288230376151711744, (229540602323231 : ℚ) / 576460752303423488⟩], ![⟨(90876055260133 : ℚ) / 288230376151711744, (228500282727633 : ℚ) / 576460752303423488⟩, ⟨(-1300511547332795 : ℚ) / 1152921504606846976, (-1232026917424371 : ℚ) / 1152921504606846976⟩, ⟨(-800571364139929 : ℚ) / 1152921504606846976, (-615208524294857 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step141_accepted : step141.check = true := by
  apply step141.check_of_parts ABCFlow.Leg6Trace.Q3.step141_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
