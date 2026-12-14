/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState38
import ABCFlow.Leg6Data.Q3TangentState37
import ABCFlow.Leg6Trace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(3945188056785 : ℚ) / 288230376151711744, (16413016283397 : ℚ) / 1152921504606846976⟩, ⟨(-30944429118645 : ℚ) / 1152921504606846976, (-28719352985183 : ℚ) / 1152921504606846976⟩, ⟨(-4173243760713 : ℚ) / 1152921504606846976, (-1387898733907 : ℚ) / 1152921504606846976⟩], ![⟨(28456682769419 : ℚ) / 1152921504606846976, (72584323891945 : ℚ) / 1152921504606846976⟩, ⟨(530871066419143 : ℚ) / 1152921504606846976, (315682055951917 : ℚ) / 576460752303423488⟩, ⟨(834595921999303 : ℚ) / 1152921504606846976, (918343733950527 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg6Trace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
