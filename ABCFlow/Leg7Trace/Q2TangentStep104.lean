/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState105
import ABCFlow.Leg7Data.Q2TangentState104
import ABCFlow.Leg7Trace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-172063445946649 : ℚ) / 1152921504606846976, (-34241463852845 : ℚ) / 288230376151711744⟩, ⟨(-910217547771863 : ℚ) / 1152921504606846976, (-24857729302523 : ℚ) / 36028797018963968⟩, ⟨(-982113240643911 : ℚ) / 1152921504606846976, (-864412900267277 : ℚ) / 1152921504606846976⟩], ![⟨(-122774684142969 : ℚ) / 288230376151711744, (-11088112791351 : ℚ) / 36028797018963968⟩, ⟨(-1631605297003525 : ℚ) / 576460752303423488, (-709281589930877 : ℚ) / 288230376151711744⟩, ⟨(-3403694586559611 : ℚ) / 1152921504606846976, (-1486792410326765 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg7Trace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
