/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-11925947335 : ℚ) / 1152921504606846976, (11925947879 : ℚ) / 1152921504606846976⟩, ⟨(-8571577553 : ℚ) / 576460752303423488, (2142894389 : ℚ) / 144115188075855872⟩, ⟨(-7371417831 : ℚ) / 576460752303423488, (14742835657 : ℚ) / 1152921504606846976⟩], ![⟨(-182803711715 : ℚ) / 1152921504606846976, (91401855207 : ℚ) / 576460752303423488⟩, ⟨(-78031650465 : ℚ) / 576460752303423488, (78031650457 : ℚ) / 576460752303423488⟩, ⟨(-133327075385 : ℚ) / 1152921504606846976, (33331768845 : ℚ) / 288230376151711744⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state69, box69⟩

end ABCFlow.Leg3Tangent.Q3
