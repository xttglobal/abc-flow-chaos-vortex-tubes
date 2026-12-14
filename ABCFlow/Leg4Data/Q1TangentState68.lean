/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-13096530705 : ℚ) / 1152921504606846976, (6548266569 : ℚ) / 576460752303423488⟩, ⟨(-14892902727 : ℚ) / 1152921504606846976, (7446451369 : ℚ) / 576460752303423488⟩, ⟨(-6813754957 : ℚ) / 576460752303423488, (13627509915 : ℚ) / 1152921504606846976⟩], ![⟨(-27907660719 : ℚ) / 144115188075855872, (13953830165 : ℚ) / 72057594037927936⟩, ⟨(-124830206251 : ℚ) / 1152921504606846976, (124830206243 : ℚ) / 1152921504606846976⟩, ⟨(-113622409361 : ℚ) / 1152921504606846976, (113622409361 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state68, box68⟩

end ABCFlow.Leg4Tangent.Q1
