/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-436601611023 : ℚ) / 288230376151711744, (873203222721 : ℚ) / 576460752303423488⟩, ⟨(-1182573793721 : ℚ) / 1152921504606846976, (295643448429 : ℚ) / 288230376151711744⟩, ⟨(-543131793615 : ℚ) / 1152921504606846976, (543131793611 : ℚ) / 1152921504606846976⟩], ![⟨(-11343333588781 : ℚ) / 1152921504606846976, (11343333590153 : ℚ) / 1152921504606846976⟩, ⟨(-7449157792731 : ℚ) / 1152921504606846976, (3724578896387 : ℚ) / 576460752303423488⟩, ⟨(-3362444687523 : ℚ) / 1152921504606846976, (1681222343787 : ℚ) / 576460752303423488⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state118, box118⟩

end ABCFlow.Leg7Tangent.Q2
