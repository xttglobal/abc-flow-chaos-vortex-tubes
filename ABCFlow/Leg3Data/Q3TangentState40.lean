/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-20770915 : ℚ) / 576460752303423488, (5192735 : ℚ) / 144115188075855872⟩, ⟨(-11327689 : ℚ) / 1152921504606846976, (707981 : ℚ) / 72057594037927936⟩, ⟨(-6178855 : ℚ) / 1152921504606846976, (6178853 : ℚ) / 1152921504606846976⟩], ![⟨(-6503803741 : ℚ) / 1152921504606846976, (6503803625 : ℚ) / 1152921504606846976⟩, ⟨(-579428853 : ℚ) / 576460752303423488, (1158857681 : ℚ) / 1152921504606846976⟩, ⟨(-372393155 : ℚ) / 1152921504606846976, (186196577 : ℚ) / 576460752303423488⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state40, box40⟩

end ABCFlow.Leg3Tangent.Q3
