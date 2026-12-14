/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState65
import ABCFlow.Leg4Data.Q3TangentState64
import ABCFlow.Leg4Trace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(655055796870685 : ℚ) / 1152921504606846976, (683724800736483 : ℚ) / 1152921504606846976⟩, ⟨(-161428916361025 : ℚ) / 288230376151711744, (-624221861664341 : ℚ) / 1152921504606846976⟩, ⟨(249577552762345 : ℚ) / 576460752303423488, (265153623120919 : ℚ) / 576460752303423488⟩], ![⟨(3527656735498623 : ℚ) / 1152921504606846976, (1856056933377303 : ℚ) / 576460752303423488⟩, ⟨(-971687511352981 : ℚ) / 288230376151711744, (-3732689206840713 : ℚ) / 1152921504606846976⟩, ⟨(2974544432100943 : ℚ) / 1152921504606846976, (3122582534761695 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg4Trace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
