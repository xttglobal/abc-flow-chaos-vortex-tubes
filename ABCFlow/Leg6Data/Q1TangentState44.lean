/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-182592025 : ℚ) / 1152921504606846976, (182592025 : ℚ) / 1152921504606846976⟩, ⟨(-31340413 : ℚ) / 576460752303423488, (62680817 : ℚ) / 1152921504606846976⟩, ⟨(-97738741 : ℚ) / 1152921504606846976, (97738739 : ℚ) / 1152921504606846976⟩], ![⟨(-2704608805 : ℚ) / 576460752303423488, (1352304395 : ℚ) / 288230376151711744⟩, ⟨(-940628715 : ℚ) / 576460752303423488, (470314365 : ℚ) / 288230376151711744⟩, ⟨(-1517012703 : ℚ) / 576460752303423488, (3034025409 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state44, box44⟩

end ABCFlow.Leg6Tangent.Q1
