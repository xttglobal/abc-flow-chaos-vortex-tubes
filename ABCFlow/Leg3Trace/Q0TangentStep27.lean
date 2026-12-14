/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState28
import ABCFlow.Leg3Data.Q0TangentState27
import ABCFlow.Leg3Trace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5237252562661 : ℚ) / 1152921504606846976, (5968101915973 : ℚ) / 1152921504606846976⟩, ⟨(-173940194359 : ℚ) / 144115188075855872, (-537256623543 : ℚ) / 576460752303423488⟩, ⟨(4545694373303 : ℚ) / 1152921504606846976, (2519012704485 : ℚ) / 576460752303423488⟩], ![⟨(-12224870925123 : ℚ) / 1152921504606846976, (-4421516497995 : ℚ) / 1152921504606846976⟩, ⟨(-178138557067025 : ℚ) / 288230376151711744, (-690100340437275 : ℚ) / 1152921504606846976⟩, ⟨(-660235132355399 : ℚ) / 1152921504606846976, (-641195184564545 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg3Trace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
