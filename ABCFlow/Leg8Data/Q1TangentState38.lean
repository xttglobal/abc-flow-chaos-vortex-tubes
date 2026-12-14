/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-33036459 : ℚ) / 1152921504606846976, (8259117 : ℚ) / 288230376151711744⟩, ⟨(-10767621 : ℚ) / 1152921504606846976, (42061 : ℚ) / 4503599627370496⟩, ⟨(-1255277 : ℚ) / 288230376151711744, (1255277 : ℚ) / 288230376151711744⟩], ![⟨(-2295116927 : ℚ) / 576460752303423488, (286889619 : ℚ) / 72057594037927936⟩, ⟨(-1102902371 : ℚ) / 1152921504606846976, (275725595 : ℚ) / 288230376151711744⟩, ⟨(-313647079 : ℚ) / 1152921504606846976, (156823539 : ℚ) / 576460752303423488⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state38, box38⟩

end ABCFlow.Leg8Tangent.Q1
