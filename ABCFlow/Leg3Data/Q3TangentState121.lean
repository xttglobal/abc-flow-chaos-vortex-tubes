/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1063297633441 : ℚ) / 576460752303423488, (2126595267441 : ℚ) / 1152921504606846976⟩, ⟨(-808786035197 : ℚ) / 1152921504606846976, (202196508789 : ℚ) / 288230376151711744⟩, ⟨(-277219105799 : ℚ) / 1152921504606846976, (277219105773 : ℚ) / 1152921504606846976⟩], ![⟨(-16035846858185 : ℚ) / 1152921504606846976, (8017923428559 : ℚ) / 576460752303423488⟩, ⟨(-746698493299 : ℚ) / 144115188075855872, (5973587946329 : ℚ) / 1152921504606846976⟩, ⟨(-2014754993553 : ℚ) / 1152921504606846976, (503688748377 : ℚ) / 288230376151711744⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state121, box121⟩

end ABCFlow.Leg3Tangent.Q3
