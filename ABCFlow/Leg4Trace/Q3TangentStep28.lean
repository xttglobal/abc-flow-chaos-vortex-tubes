/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState29
import ABCFlow.Leg4Data.Q3TangentState28
import ABCFlow.Leg4Trace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(5611714791371 : ℚ) / 1152921504606846976, (800845870791 : ℚ) / 144115188075855872⟩, ⟨(-843572550153 : ℚ) / 576460752303423488, (-1313954959325 : ℚ) / 1152921504606846976⟩, ⟨(2365813893783 : ℚ) / 576460752303423488, (5257065586425 : ℚ) / 1152921504606846976⟩], ![⟨(-4818813525387 : ℚ) / 576460752303423488, (-2385963858377 : ℚ) / 1152921504606846976⟩, ⟨(-182447812015849 : ℚ) / 288230376151711744, (-709400161059927 : ℚ) / 1152921504606846976⟩, ⟨(-84915889594599 : ℚ) / 144115188075855872, (-662255182246719 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg4Trace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
