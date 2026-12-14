/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-48733436211 : ℚ) / 288230376151711744, (48733436113 : ℚ) / 288230376151711744⟩, ⟨(-60900485953 : ℚ) / 1152921504606846976, (60900485935 : ℚ) / 1152921504606846976⟩, ⟨(-45093983557 : ℚ) / 1152921504606846976, (45093983571 : ℚ) / 1152921504606846976⟩], ![⟨(-457450438201 : ℚ) / 288230376151711744, (1829801754201 : ℚ) / 1152921504606846976⟩, ⟨(-271905068097 : ℚ) / 576460752303423488, (135952534049 : ℚ) / 288230376151711744⟩, ⟨(-402241396727 : ℚ) / 1152921504606846976, (201120698363 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state86, box86⟩

end ABCFlow.Leg3Tangent.Q0
