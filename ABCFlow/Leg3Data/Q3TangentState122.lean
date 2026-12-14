/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-2462691677455 : ℚ) / 1152921504606846976, (2462691678079 : ℚ) / 1152921504606846976⟩, ⟨(-775050730651 : ℚ) / 1152921504606846976, (193762682653 : ℚ) / 288230376151711744⟩, ⟨(-259950960619 : ℚ) / 1152921504606846976, (259950960595 : ℚ) / 1152921504606846976⟩], ![⟨(-4638188699143 : ℚ) / 288230376151711744, (18552754795399 : ℚ) / 1152921504606846976⟩, ⟨(-5722286295523 : ℚ) / 1152921504606846976, (2861143147731 : ℚ) / 576460752303423488⟩, ⟨(-1888824780377 : ℚ) / 1152921504606846976, (944412390167 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state122, box122⟩

end ABCFlow.Leg3Tangent.Q3
