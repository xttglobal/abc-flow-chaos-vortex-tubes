/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState121
import ABCFlow.Leg8Data.Q3TangentState120
import ABCFlow.Leg8Trace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(29617869385121 : ℚ) / 144115188075855872, (141417311595845 : ℚ) / 576460752303423488⟩, ⟨(30620043467657 : ℚ) / 576460752303423488, (7289893169485 : ℚ) / 72057594037927936⟩, ⟨(-384805187510763 : ℚ) / 1152921504606846976, (-172435500218703 : ℚ) / 576460752303423488⟩], ![⟨(494571418956315 : ℚ) / 576460752303423488, (1190136520539219 : ℚ) / 1152921504606846976⟩, ⟨(180848362724849 : ℚ) / 576460752303423488, (18622327943549 : ℚ) / 36028797018963968⟩, ⟨(-48396412035205 : ℚ) / 36028797018963968, (-168890091226489 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg8Trace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
