/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-1698462790617 : ℚ) / 576460752303423488, (3396925583261 : ℚ) / 1152921504606846976⟩, ⟨(-957356739547 : ℚ) / 1152921504606846976, (478678369785 : ℚ) / 576460752303423488⟩, ⟨(-324016501087 : ℚ) / 1152921504606846976, (324016501095 : ℚ) / 1152921504606846976⟩], ![⟨(-23125185142477 : ℚ) / 1152921504606846976, (11562592569923 : ℚ) / 576460752303423488⟩, ⟨(-6376167398567 : ℚ) / 1152921504606846976, (6376167398569 : ℚ) / 1152921504606846976⟩, ⟨(-1060995046711 : ℚ) / 576460752303423488, (530497523357 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state124, box124⟩

end ABCFlow.Leg4Tangent.Q1
