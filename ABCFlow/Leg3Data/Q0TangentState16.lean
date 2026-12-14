/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-352139 : ℚ) / 1152921504606846976, (22009 : ℚ) / 72057594037927936⟩, ⟨(-126861 : ℚ) / 576460752303423488, (253719 : ℚ) / 1152921504606846976⟩, ⟨(-91423 : ℚ) / 1152921504606846976, (91423 : ℚ) / 1152921504606846976⟩], ![⟨(-95380259 : ℚ) / 1152921504606846976, (95380261 : ℚ) / 1152921504606846976⟩, ⟨(-68814223 : ℚ) / 1152921504606846976, (17203557 : ℚ) / 288230376151711744⟩, ⟨(-24711749 : ℚ) / 1152921504606846976, (24711753 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state16, box16⟩

end ABCFlow.Leg3Tangent.Q0
