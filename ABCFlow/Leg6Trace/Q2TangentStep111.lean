/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState112
import ABCFlow.Leg6Data.Q2TangentState111
import ABCFlow.Leg6Trace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(-316015671388203 : ℚ) / 1152921504606846976, (-269407975179153 : ℚ) / 1152921504606846976⟩, ⟨(161055107248573 : ℚ) / 1152921504606846976, (101450137198345 : ℚ) / 576460752303423488⟩, ⟨(-64212281633101 : ℚ) / 288230376151711744, (-224144321316793 : ℚ) / 1152921504606846976⟩], ![⟨(1149405910568569 : ℚ) / 1152921504606846976, (1362128495019537 : ℚ) / 1152921504606846976⟩, ⟨(-1726032558139595 : ℚ) / 1152921504606846976, (-781109885970277 : ℚ) / 576460752303423488⟩, ⟨(82462960677777 : ℚ) / 288230376151711744, (548349040814559 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg6Trace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
