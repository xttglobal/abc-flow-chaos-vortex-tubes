/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-982511 : ℚ) / 1152921504606846976, (982511 : ℚ) / 1152921504606846976⟩, ⟨(-792619 : ℚ) / 1152921504606846976, (396307 : ℚ) / 576460752303423488⟩, ⟨(-79829 : ℚ) / 576460752303423488, (39915 : ℚ) / 288230376151711744⟩], ![⟨(-54719265 : ℚ) / 288230376151711744, (27359633 : ℚ) / 144115188075855872⟩, ⟨(-88363403 : ℚ) / 576460752303423488, (176726813 : ℚ) / 1152921504606846976⟩, ⟨(-16881535 : ℚ) / 576460752303423488, (131887 : ℚ) / 4503599627370496⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state22, box22⟩

end ABCFlow.Leg7Tangent.Q3
