/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3501615 : ℚ) / 144115188075855872, (28012895 : ℚ) / 1152921504606846976⟩, ⟨(-16828787 : ℚ) / 1152921504606846976, (8414389 : ℚ) / 576460752303423488⟩, ⟨(-14197921 : ℚ) / 1152921504606846976, (7098961 : ℚ) / 576460752303423488⟩], ![⟨(-269526993 : ℚ) / 576460752303423488, (269527013 : ℚ) / 576460752303423488⟩, ⟨(-45772755 : ℚ) / 144115188075855872, (366182071 : ℚ) / 1152921504606846976⟩, ⟨(-84956051 : ℚ) / 288230376151711744, (84956051 : ℚ) / 288230376151711744⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state29, box29⟩

end ABCFlow.Leg6Tangent.Q1
