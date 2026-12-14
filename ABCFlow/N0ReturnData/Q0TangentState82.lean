/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-134479800489 : ℚ) / 1152921504606846976, (134479800431 : ℚ) / 1152921504606846976⟩, ⟨(-3529832651 : ℚ) / 72057594037927936, (28238661209 : ℚ) / 576460752303423488⟩, ⟨(-8326691339 : ℚ) / 144115188075855872, (33306765353 : ℚ) / 576460752303423488⟩], ![⟨(-274025683849 : ℚ) / 288230376151711744, (68506420977 : ℚ) / 72057594037927936⟩, ⟨(-437283385027 : ℚ) / 1152921504606846976, (437283385027 : ℚ) / 1152921504606846976⟩, ⟨(-257495677259 : ℚ) / 576460752303423488, (257495677261 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state82, box82⟩

end ABCFlow.N0ReturnTangent.Q0
