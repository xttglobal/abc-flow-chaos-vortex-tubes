/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-4672990973929 : ℚ) / 1152921504606846976, (4672990973925 : ℚ) / 1152921504606846976⟩, ⟨(-809536148421 : ℚ) / 1152921504606846976, (202384037099 : ℚ) / 288230376151711744⟩, ⟨(-240973374711 : ℚ) / 1152921504606846976, (60243343675 : ℚ) / 288230376151711744⟩], ![⟨(-30261262954389 : ℚ) / 1152921504606846976, (30261262954713 : ℚ) / 1152921504606846976⟩, ⟨(-2570411214967 : ℚ) / 576460752303423488, (5140822429957 : ℚ) / 1152921504606846976⟩, ⟨(-376513786449 : ℚ) / 288230376151711744, (1506055145805 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state125, box125⟩

end ABCFlow.N0ReturnTangent.Q0
