/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState119
import ABCFlow.N0ReturnData.Q0TangentState118
import ABCFlow.N0ReturnTrace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(82570309225961 : ℚ) / 576460752303423488, (24637622765563 : ℚ) / 144115188075855872⟩, ⟨(-9542102742815 : ℚ) / 576460752303423488, (12090183272715 : ℚ) / 576460752303423488⟩, ⟨(-306229091285357 : ℚ) / 1152921504606846976, (-71207180125365 : ℚ) / 288230376151711744⟩], ![⟨(184422494976793 : ℚ) / 288230376151711744, (441408785222857 : ℚ) / 576460752303423488⟩, ⟨(34667005329151 : ℚ) / 1152921504606846976, (55892911095441 : ℚ) / 288230376151711744⟩, ⟨(-1261208852569629 : ℚ) / 1152921504606846976, (-1139496837250277 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.N0ReturnTrace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
