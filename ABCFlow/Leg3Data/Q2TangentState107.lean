/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-76783079587 : ℚ) / 288230376151711744, (307132316575 : ℚ) / 1152921504606846976⟩, ⟨(-108264576611 : ℚ) / 576460752303423488, (216529153211 : ℚ) / 1152921504606846976⟩, ⟨(-139335098207 : ℚ) / 1152921504606846976, (69667549105 : ℚ) / 576460752303423488⟩], ![⟨(-2738499424329 : ℚ) / 1152921504606846976, (2738499424519 : ℚ) / 1152921504606846976⟩, ⟨(-1671228625399 : ℚ) / 1152921504606846976, (104451789087 : ℚ) / 72057594037927936⟩, ⟨(-31746157237 : ℚ) / 36028797018963968, (31746157237 : ℚ) / 36028797018963968⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state107, box107⟩

end ABCFlow.Leg3Tangent.Q2
