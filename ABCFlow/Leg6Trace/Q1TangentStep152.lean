/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState153
import ABCFlow.Leg6Data.Q1TangentState152
import ABCFlow.Leg6Trace.Q1Step152

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step152 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step152
  inputBox := box152
  outputBox := box153
  tubeBox := ![![⟨(19511210379393 : ℚ) / 144115188075855872, (13468735929277 : ℚ) / 72057594037927936⟩, ⟨(680154642366837 : ℚ) / 576460752303423488, (47772417843015 : ℚ) / 36028797018963968⟩, ⟨(1428501301554345 : ℚ) / 1152921504606846976, (1591745822152021 : ℚ) / 1152921504606846976⟩], ![⟨(-156980164974525 : ℚ) / 288230376151711744, (-496601820646723 : ℚ) / 1152921504606846976⟩, ⟨(-243063165181609 : ℚ) / 72057594037927936, (-107087967589673 : ℚ) / 36028797018963968⟩, ⟨(-1856511130355093 : ℚ) / 576460752303423488, (-1623573197393853 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step152_accepted : step152.check = true := by
  apply step152.check_of_parts ABCFlow.Leg6Trace.Q1.step152_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
