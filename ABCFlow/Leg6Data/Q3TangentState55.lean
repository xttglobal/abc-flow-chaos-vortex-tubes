/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-475661303 : ℚ) / 576460752303423488, (118915315 : ℚ) / 144115188075855872⟩, ⟨(-35011955 : ℚ) / 576460752303423488, (70023911 : ℚ) / 1152921504606846976⟩, ⟨(-91166389 : ℚ) / 1152921504606846976, (45583191 : ℚ) / 576460752303423488⟩], ![⟨(-28788175333 : ℚ) / 1152921504606846976, (28788175355 : ℚ) / 1152921504606846976⟩, ⟨(-2094094021 : ℚ) / 1152921504606846976, (1047047011 : ℚ) / 576460752303423488⟩, ⟨(-2778554953 : ℚ) / 1152921504606846976, (2778554957 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state55, box55⟩

end ABCFlow.Leg6Tangent.Q3
