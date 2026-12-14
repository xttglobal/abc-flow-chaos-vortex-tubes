/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-422485452785 : ℚ) / 144115188075855872, (3379883620903 : ℚ) / 1152921504606846976⟩, ⟨(-475524757057 : ℚ) / 576460752303423488, (951049514153 : ℚ) / 1152921504606846976⟩, ⟨(-160727646449 : ℚ) / 576460752303423488, (321455292923 : ℚ) / 1152921504606846976⟩], ![⟨(-22966505157383 : ℚ) / 1152921504606846976, (22966505156885 : ℚ) / 1152921504606846976⟩, ⟨(-6321898415581 : ℚ) / 1152921504606846976, (6321898415527 : ℚ) / 1152921504606846976⟩, ⟨(-2101022314033 : ℚ) / 1152921504606846976, (525255578497 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state124, box124⟩

end ABCFlow.Leg4Tangent.Q0
