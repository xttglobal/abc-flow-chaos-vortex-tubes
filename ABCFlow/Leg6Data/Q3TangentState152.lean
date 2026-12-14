/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State152
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box152 : Fin 2 → JetChecker.Box := ![![⟨(-1471284831509 : ℚ) / 576460752303423488, (45977650939 : ℚ) / 18014398509481984⟩, ⟨(-294927115275 : ℚ) / 1152921504606846976, (18432944705 : ℚ) / 72057594037927936⟩, ⟨(-70051760327 : ℚ) / 576460752303423488, (140103520659 : ℚ) / 1152921504606846976⟩], ![⟨(-30477318866707 : ℚ) / 1152921504606846976, (30477318866055 : ℚ) / 1152921504606846976⟩, ⟨(-1883977043663 : ℚ) / 1152921504606846976, (29437141307 : ℚ) / 18014398509481984⟩, ⟨(-852514623865 : ℚ) / 1152921504606846976, (426257311931 : ℚ) / 576460752303423488⟩]]

def state152 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state152, box152⟩

end ABCFlow.Leg6Tangent.Q3
