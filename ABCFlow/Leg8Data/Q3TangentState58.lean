/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-3642998023 : ℚ) / 1152921504606846976, (3642998405 : ℚ) / 1152921504606846976⟩, ⟨(-858213751 : ℚ) / 576460752303423488, (858213755 : ℚ) / 576460752303423488⟩, ⟨(-1484278153 : ℚ) / 1152921504606846976, (185534769 : ℚ) / 144115188075855872⟩], ![⟨(-33132535115 : ℚ) / 288230376151711744, (33132535265 : ℚ) / 288230376151711744⟩, ⟨(-2031333961 : ℚ) / 144115188075855872, (16250671695 : ℚ) / 1152921504606846976⟩, ⟨(-13617451339 : ℚ) / 1152921504606846976, (3404362835 : ℚ) / 288230376151711744⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state58, box58⟩

end ABCFlow.Leg8Tangent.Q3
