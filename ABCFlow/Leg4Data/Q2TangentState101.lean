/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-768526222355 : ℚ) / 1152921504606846976, (384263111309 : ℚ) / 576460752303423488⟩, ⟨(-106355736929 : ℚ) / 1152921504606846976, (3323616779 : ℚ) / 36028797018963968⟩, ⟨(-72728307121 : ℚ) / 1152921504606846976, (72728307123 : ℚ) / 1152921504606846976⟩], ![⟨(-202473567899 : ℚ) / 36028797018963968, (6479154173371 : ℚ) / 1152921504606846976⟩, ⟨(-793152097815 : ℚ) / 1152921504606846976, (793152097825 : ℚ) / 1152921504606846976⟩, ⟨(-129825444745 : ℚ) / 288230376151711744, (519301778975 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state101, box101⟩

end ABCFlow.Leg4Tangent.Q2
