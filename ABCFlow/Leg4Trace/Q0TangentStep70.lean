/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState71
import ABCFlow.Leg4Data.Q0TangentState70
import ABCFlow.Leg4Trace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(44248668722607 : ℚ) / 144115188075855872, (407241412029535 : ℚ) / 1152921504606846976⟩, ⟨(-397221197611257 : ℚ) / 1152921504606846976, (-346472215590521 : ℚ) / 1152921504606846976⟩, ⟨(168594800286635 : ℚ) / 1152921504606846976, (228715841499979 : ℚ) / 1152921504606846976⟩], ![⟨(1741689440120843 : ℚ) / 1152921504606846976, (2057140033241187 : ℚ) / 1152921504606846976⟩, ⟨(-576467939029013 : ℚ) / 288230376151711744, (-497055312331097 : ℚ) / 288230376151711744⟩, ⟨(1264440185890343 : ℚ) / 1152921504606846976, (789985955148295 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg4Trace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
