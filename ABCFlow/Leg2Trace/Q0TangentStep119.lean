/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState120
import ABCFlow.Leg2Data.Q0TangentState119
import ABCFlow.Leg2Trace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(11220591446991 : ℚ) / 72057594037927936, (6678674995021 : ℚ) / 36028797018963968⟩, ⟨(18741493226253 : ℚ) / 1152921504606846976, (62353825706285 : ℚ) / 1152921504606846976⟩, ⟨(-153767747638843 : ℚ) / 576460752303423488, (-280648645895333 : ℚ) / 1152921504606846976⟩], ![⟨(851434121605169 : ℚ) / 1152921504606846976, (254731684964199 : ℚ) / 288230376151711744⟩, ⟨(199559816805869 : ℚ) / 1152921504606846976, (202782564379193 : ℚ) / 576460752303423488⟩, ⟨(-1379399223403233 : ℚ) / 1152921504606846976, (-1224394060413381 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg2Trace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
