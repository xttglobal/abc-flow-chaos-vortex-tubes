/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-167060226929 : ℚ) / 288230376151711744, (668240903867 : ℚ) / 1152921504606846976⟩, ⟨(-111995109713 : ℚ) / 1152921504606846976, (111995109711 : ℚ) / 1152921504606846976⟩, ⟨(-63294761441 : ℚ) / 1152921504606846976, (31647380719 : ℚ) / 576460752303423488⟩], ![⟨(-5285375453739 : ℚ) / 1152921504606846976, (5285375453975 : ℚ) / 1152921504606846976⟩, ⟨(-849109483659 : ℚ) / 1152921504606846976, (849109483641 : ℚ) / 1152921504606846976⟩, ⟨(-477711866045 : ℚ) / 1152921504606846976, (477711866055 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state92, box92⟩

end ABCFlow.Leg7Tangent.Q0
