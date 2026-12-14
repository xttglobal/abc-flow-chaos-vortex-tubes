/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-137951769 : ℚ) / 576460752303423488, (34487863 : ℚ) / 144115188075855872⟩, ⟨(-7081149 : ℚ) / 144115188075855872, (56649171 : ℚ) / 1152921504606846976⟩, ⟨(-24546153 : ℚ) / 576460752303423488, (24546153 : ℚ) / 576460752303423488⟩], ![⟨(-29940707625 : ℚ) / 1152921504606846976, (29940708041 : ℚ) / 1152921504606846976⟩, ⟨(-1757845455 : ℚ) / 1152921504606846976, (1757845459 : ℚ) / 1152921504606846976⟩, ⟨(-253823755 : ℚ) / 288230376151711744, (507647511 : ℚ) / 576460752303423488⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state49, box49⟩

end ABCFlow.Leg4Tangent.Q3
