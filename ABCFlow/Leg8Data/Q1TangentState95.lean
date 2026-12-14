/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-779796477071 : ℚ) / 1152921504606846976, (779796477409 : ℚ) / 1152921504606846976⟩, ⟨(-90101252861 : ℚ) / 1152921504606846976, (22525313215 : ℚ) / 288230376151711744⟩, ⟨(-66774853363 : ℚ) / 1152921504606846976, (33387426683 : ℚ) / 576460752303423488⟩], ![⟨(-1460757266027 : ℚ) / 288230376151711744, (5843029066359 : ℚ) / 1152921504606846976⟩, ⟨(-636246902491 : ℚ) / 1152921504606846976, (159061725619 : ℚ) / 288230376151711744⟩, ⟨(-465000261899 : ℚ) / 1152921504606846976, (465000261907 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state95, box95⟩

end ABCFlow.Leg8Tangent.Q1
