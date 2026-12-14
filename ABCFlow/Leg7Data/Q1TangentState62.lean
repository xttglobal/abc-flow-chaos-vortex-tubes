/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-4594517347 : ℚ) / 576460752303423488, (9189029547 : ℚ) / 1152921504606846976⟩, ⟨(-4939690143 : ℚ) / 1152921504606846976, (308730633 : ℚ) / 72057594037927936⟩, ⟨(-5728934087 : ℚ) / 1152921504606846976, (5728934085 : ℚ) / 1152921504606846976⟩], ![⟨(-29458726873 : ℚ) / 144115188075855872, (58917453879 : ℚ) / 288230376151711744⟩, ⟨(-5535154619 : ℚ) / 144115188075855872, (22140618477 : ℚ) / 576460752303423488⟩, ⟨(-12628938761 : ℚ) / 288230376151711744, (50515755047 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state62, box62⟩

end ABCFlow.Leg7Tangent.Q1
