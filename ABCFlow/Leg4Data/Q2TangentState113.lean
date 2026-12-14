/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-389402370565 : ℚ) / 1152921504606846976, (194701185321 : ℚ) / 576460752303423488⟩, ⟨(-224086995675 : ℚ) / 576460752303423488, (448173991343 : ℚ) / 1152921504606846976⟩, ⟨(-48346941745 : ℚ) / 144115188075855872, (96693883491 : ℚ) / 288230376151711744⟩], ![⟨(-1493753016603 : ℚ) / 576460752303423488, (2987506033383 : ℚ) / 1152921504606846976⟩, ⟨(-3060653088713 : ℚ) / 1152921504606846976, (1530326544363 : ℚ) / 576460752303423488⟩, ⟨(-79548694031 : ℚ) / 36028797018963968, (2545558208969 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state113, box113⟩

end ABCFlow.Leg4Tangent.Q2
