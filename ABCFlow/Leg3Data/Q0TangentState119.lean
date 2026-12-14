/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1496032059843 : ℚ) / 1152921504606846976, (1496032059563 : ℚ) / 1152921504606846976⟩, ⟨(-101351153541 : ℚ) / 144115188075855872, (12668894193 : ℚ) / 18014398509481984⟩, ⟨(-293847517775 : ℚ) / 1152921504606846976, (293847517803 : ℚ) / 1152921504606846976⟩], ![⟨(-5636797844941 : ℚ) / 576460752303423488, (5636797845407 : ℚ) / 576460752303423488⟩, ⟨(-2982283177047 : ℚ) / 576460752303423488, (1491141588519 : ℚ) / 288230376151711744⟩, ⟨(-2125576580213 : ℚ) / 1152921504606846976, (1062788290099 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state119, box119⟩

end ABCFlow.Leg3Tangent.Q0
