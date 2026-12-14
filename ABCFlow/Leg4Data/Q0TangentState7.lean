/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-46711 : ℚ) / 1152921504606846976, (46713 : ℚ) / 1152921504606846976⟩, ⟨(-2739 : ℚ) / 72057594037927936, (43823 : ℚ) / 1152921504606846976⟩, ⟨(-38509 : ℚ) / 1152921504606846976, (38507 : ℚ) / 1152921504606846976⟩], ![⟨(-6602617 : ℚ) / 576460752303423488, (13205235 : ℚ) / 1152921504606846976⟩, ⟨(-12458103 : ℚ) / 1152921504606846976, (1557263 : ℚ) / 144115188075855872⟩, ⟨(-1370471 : ℚ) / 144115188075855872, (10963769 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state7, box7⟩

end ABCFlow.Leg4Tangent.Q0
