/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-91264815 : ℚ) / 576460752303423488, (45632407 : ℚ) / 288230376151711744⟩, ⟨(-62655833 : ℚ) / 1152921504606846976, (62655827 : ℚ) / 1152921504606846976⟩, ⟨(-97711403 : ℚ) / 1152921504606846976, (97711395 : ℚ) / 1152921504606846976⟩], ![⟨(-5406125459 : ℚ) / 1152921504606846976, (2703062731 : ℚ) / 576460752303423488⟩, ⟨(-235010083 : ℚ) / 144115188075855872, (1880080661 : ℚ) / 1152921504606846976⟩, ⟨(-1516207543 : ℚ) / 576460752303423488, (1516207541 : ℚ) / 576460752303423488⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state44, box44⟩

end ABCFlow.Leg6Tangent.Q2
