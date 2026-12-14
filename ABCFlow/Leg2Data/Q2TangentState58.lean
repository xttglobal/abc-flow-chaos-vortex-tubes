/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-3009109457 : ℚ) / 1152921504606846976, (1504555545 : ℚ) / 576460752303423488⟩, ⟨(-694696157 : ℚ) / 576460752303423488, (1389392315 : ℚ) / 1152921504606846976⟩, ⟨(-151093351 : ℚ) / 144115188075855872, (604373405 : ℚ) / 576460752303423488⟩], ![⟨(-64467184903 : ℚ) / 576460752303423488, (64467184865 : ℚ) / 576460752303423488⟩, ⟨(-7543825789 : ℚ) / 576460752303423488, (15087651577 : ℚ) / 1152921504606846976⟩, ⟨(-1588334931 : ℚ) / 144115188075855872, (6353339723 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state58, box58⟩

end ABCFlow.Leg2Tangent.Q2
