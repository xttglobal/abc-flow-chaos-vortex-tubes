/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-362005496047 : ℚ) / 576460752303423488, (724010990943 : ℚ) / 1152921504606846976⟩, ⟨(-88765589067 : ℚ) / 1152921504606846976, (5547849317 : ℚ) / 72057594037927936⟩, ⟨(-61561447253 : ℚ) / 1152921504606846976, (3847590453 : ℚ) / 72057594037927936⟩], ![⟨(-5425543467181 : ℚ) / 1152921504606846976, (5425543473439 : ℚ) / 1152921504606846976⟩, ⟨(-315442197411 : ℚ) / 576460752303423488, (630884394823 : ℚ) / 1152921504606846976⟩, ⟨(-433033821903 : ℚ) / 1152921504606846976, (27064613869 : ℚ) / 72057594037927936⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state94, box94⟩

end ABCFlow.Leg8Tangent.Q0
