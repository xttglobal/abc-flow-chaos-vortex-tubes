/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState123
import ABCFlow.Leg4Data.Q3TangentState122
import ABCFlow.Leg4Trace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(30850707659031 : ℚ) / 144115188075855872, (294280791272479 : ℚ) / 1152921504606846976⟩, ⟨(83495890377151 : ℚ) / 1152921504606846976, (139842990463459 : ℚ) / 1152921504606846976⟩, ⟨(-98542069693921 : ℚ) / 288230376151711744, (-87899320719825 : ℚ) / 288230376151711744⟩], ![⟨(127331555136751 : ℚ) / 144115188075855872, (1230444190810075 : ℚ) / 1152921504606846976⟩, ⟨(27008256126669 : ℚ) / 72057594037927936, (168292410166393 : ℚ) / 288230376151711744⟩, ⟨(-1594067626866419 : ℚ) / 1152921504606846976, (-345587234763191 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg4Trace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
