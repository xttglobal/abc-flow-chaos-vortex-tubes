/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState124
import ABCFlow.Leg3Data.Q0TangentState123
import ABCFlow.Leg3Trace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(309553080689723 : ℚ) / 1152921504606846976, (2865119827797 : ℚ) / 9007199254740992⟩, ⟨(185901261402567 : ℚ) / 1152921504606846976, (246438158817337 : ℚ) / 1152921504606846976⟩, ⟨(-220198468150139 : ℚ) / 576460752303423488, (-6006331944835 : ℚ) / 18014398509481984⟩], ![⟨(1515776697141197 : ℚ) / 1152921504606846976, (1815275579510325 : ℚ) / 1152921504606846976⟩, ⟨(1008587401848945 : ℚ) / 1152921504606846976, (1319559698713367 : ℚ) / 1152921504606846976⟩, ⟨(-539971362483641 : ℚ) / 288230376151711744, (-461980986221461 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg3Trace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
