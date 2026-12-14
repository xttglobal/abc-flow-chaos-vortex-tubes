/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-70993403839 : ℚ) / 576460752303423488, (35496702269 : ℚ) / 288230376151711744⟩, ⟨(-32663317325 : ℚ) / 1152921504606846976, (32663317731 : ℚ) / 1152921504606846976⟩, ⟨(-414885687 : ℚ) / 1152921504606846976, (51860711 : ℚ) / 144115188075855872⟩], ![⟨(-2313768333135 : ℚ) / 1152921504606846976, (2313768333975 : ℚ) / 1152921504606846976⟩, ⟨(-259648952403 : ℚ) / 576460752303423488, (259648952513 : ℚ) / 576460752303423488⟩, ⟨(-1151324169 : ℚ) / 288230376151711744, (4605296677 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state109, box109⟩

end ABCFlow.Leg6Tangent.Q2
