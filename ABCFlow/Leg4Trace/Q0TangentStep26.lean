/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState27
import ABCFlow.Leg4Data.Q0TangentState26
import ABCFlow.Leg4Trace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(2167104764417 : ℚ) / 576460752303423488, (4930911911307 : ℚ) / 1152921504606846976⟩, ⟨(-1019939712799 : ℚ) / 1152921504606846976, (-785167587007 : ℚ) / 1152921504606846976⟩, ⟨(965420447073 : ℚ) / 288230376151711744, (4273105309099 : ℚ) / 1152921504606846976⟩], ![⟨(-23984875959167 : ℚ) / 1152921504606846976, (-16709861497825 : ℚ) / 1152921504606846976⟩, ⟨(-690860311286931 : ℚ) / 1152921504606846976, (-83392507592751 : ℚ) / 144115188075855872⟩, ⟨(-323868502193227 : ℚ) / 576460752303423488, (-626239006209601 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg4Trace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
