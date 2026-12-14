/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-29782786265 : ℚ) / 72057594037927936, (476524580455 : ℚ) / 1152921504606846976⟩, ⟨(-88272155949 : ℚ) / 1152921504606846976, (22068038987 : ℚ) / 288230376151711744⟩, ⟨(-52227165757 : ℚ) / 1152921504606846976, (52227165761 : ℚ) / 1152921504606846976⟩], ![⟨(-3585534073581 : ℚ) / 1152921504606846976, (28011984961 : ℚ) / 9007199254740992⟩, ⟨(-159015211387 : ℚ) / 288230376151711744, (636060845529 : ℚ) / 1152921504606846976⟩, ⟨(-23454769673 : ℚ) / 72057594037927936, (187638157389 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state90, box90⟩

end ABCFlow.Leg8Tangent.Q1
