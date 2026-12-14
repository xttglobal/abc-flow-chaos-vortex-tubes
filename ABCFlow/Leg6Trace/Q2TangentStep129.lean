/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState130
import ABCFlow.Leg6Data.Q2TangentState129
import ABCFlow.Leg6Trace.Q2Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(-681248058942635 : ℚ) / 1152921504606846976, (-598022655534335 : ℚ) / 1152921504606846976⟩, ⟨(557897503332955 : ℚ) / 1152921504606846976, (634724951878853 : ℚ) / 1152921504606846976⟩, ⟨(-5670317711875 : ℚ) / 18014398509481984, (-134365842288615 : ℚ) / 576460752303423488⟩], ![⟨(1171084822261273 : ℚ) / 576460752303423488, (691640462126819 : ℚ) / 288230376151711744⟩, ⟨(-1593068608654471 : ℚ) / 576460752303423488, (-172814222234275 : ℚ) / 72057594037927936⟩, ⟨(913613562403555 : ℚ) / 576460752303423488, (2224432644018433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg6Trace.Q2.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
