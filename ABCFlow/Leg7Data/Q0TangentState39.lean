/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-20224633 : ℚ) / 576460752303423488, (40449147 : ℚ) / 1152921504606846976⟩, ⟨(-104135 : ℚ) / 9007199254740992, (1666155 : ℚ) / 144115188075855872⟩, ⟨(-3172181 : ℚ) / 576460752303423488, (3172181 : ℚ) / 576460752303423488⟩], ![⟨(-5673811813 : ℚ) / 1152921504606846976, (5673811817 : ℚ) / 1152921504606846976⟩, ⟨(-685601087 : ℚ) / 576460752303423488, (1371202179 : ℚ) / 1152921504606846976⟩, ⟨(-406484795 : ℚ) / 1152921504606846976, (406484795 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state39, box39⟩

end ABCFlow.Leg7Tangent.Q0
