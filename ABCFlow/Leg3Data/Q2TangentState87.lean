/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-226076439531 : ℚ) / 1152921504606846976, (226076437801 : ℚ) / 1152921504606846976⟩, ⟨(-15669740655 : ℚ) / 288230376151711744, (15669740653 : ℚ) / 288230376151711744⟩, ⟨(-42572340125 : ℚ) / 1152921504606846976, (42572340127 : ℚ) / 1152921504606846976⟩], ![⟨(-2123800034207 : ℚ) / 1152921504606846976, (2123800034391 : ℚ) / 1152921504606846976⟩, ⟨(-280452539853 : ℚ) / 576460752303423488, (560905079697 : ℚ) / 1152921504606846976⟩, ⟨(-380556727231 : ℚ) / 1152921504606846976, (380556727235 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state87, box87⟩

end ABCFlow.Leg3Tangent.Q2
