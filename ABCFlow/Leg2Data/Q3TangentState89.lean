/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-329624254941 : ℚ) / 1152921504606846976, (82406063739 : ℚ) / 288230376151711744⟩, ⟨(-68923143669 : ℚ) / 1152921504606846976, (34461571833 : ℚ) / 576460752303423488⟩, ⟨(-20780904311 : ℚ) / 576460752303423488, (41561808623 : ℚ) / 1152921504606846976⟩], ![⟨(-1447389575263 : ℚ) / 576460752303423488, (723694787247 : ℚ) / 288230376151711744⟩, ⟨(-578023399711 : ℚ) / 1152921504606846976, (289011699861 : ℚ) / 576460752303423488⟩, ⟨(-347839877521 : ℚ) / 1152921504606846976, (173919938757 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state89, box89⟩

end ABCFlow.Leg2Tangent.Q3
