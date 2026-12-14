/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-34073302801 : ℚ) / 144115188075855872, (136293211029 : ℚ) / 576460752303423488⟩, ⟨(-14939146791 : ℚ) / 72057594037927936, (119513174313 : ℚ) / 576460752303423488⟩, ⟨(-202837259445 : ℚ) / 1152921504606846976, (25354657433 : ℚ) / 144115188075855872⟩], ![⟨(-2377943649997 : ℚ) / 1152921504606846976, (594485912817 : ℚ) / 288230376151711744⟩, ⟨(-1825721355537 : ℚ) / 1152921504606846976, (1825721355541 : ℚ) / 1152921504606846976⟩, ⟨(-1470994201711 : ℚ) / 1152921504606846976, (1470994201701 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state109, box109⟩

end ABCFlow.Leg3Tangent.Q0
