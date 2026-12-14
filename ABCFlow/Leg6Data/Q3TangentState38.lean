/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-5410817 : ℚ) / 72057594037927936, (43286539 : ℚ) / 576460752303423488⟩, ⟨(-16724925 : ℚ) / 288230376151711744, (16724931 : ℚ) / 288230376151711744⟩, ⟨(-44051309 : ℚ) / 1152921504606846976, (44051307 : ℚ) / 1152921504606846976⟩], ![⟨(-2430922555 : ℚ) / 1152921504606846976, (2430922557 : ℚ) / 1152921504606846976⟩, ⟨(-1958774119 : ℚ) / 1152921504606846976, (1958774119 : ℚ) / 1152921504606846976⟩, ⟨(-678185301 : ℚ) / 576460752303423488, (339092651 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state38, box38⟩

end ABCFlow.Leg6Tangent.Q3
