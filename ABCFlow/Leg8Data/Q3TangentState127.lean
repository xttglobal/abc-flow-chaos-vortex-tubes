/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-3345628052283 : ℚ) / 576460752303423488, (3345628052619 : ℚ) / 576460752303423488⟩, ⟨(-6824233995 : ℚ) / 9007199254740992, (873501951327 : ℚ) / 1152921504606846976⟩, ⟨(-60444746819 : ℚ) / 288230376151711744, (241778987261 : ℚ) / 1152921504606846976⟩], ![⟨(-40602293960525 : ℚ) / 1152921504606846976, (10150573490283 : ℚ) / 288230376151711744⟩, ⟨(-20306266569 : ℚ) / 4503599627370496, (5198404241695 : ℚ) / 1152921504606846976⟩, ⟨(-1416135003223 : ℚ) / 1152921504606846976, (708067501617 : ℚ) / 576460752303423488⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state127, box127⟩

end ABCFlow.Leg8Tangent.Q3
