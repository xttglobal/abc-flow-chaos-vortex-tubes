/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-187600597 : ℚ) / 576460752303423488, (93800261 : ℚ) / 288230376151711744⟩, ⟨(-82585863 : ℚ) / 1152921504606846976, (41292929 : ℚ) / 576460752303423488⟩, ⟨(-35375589 : ℚ) / 576460752303423488, (35375589 : ℚ) / 576460752303423488⟩], ![⟨(-15248492085 : ℚ) / 576460752303423488, (15248492519 : ℚ) / 576460752303423488⟩, ⟨(-491514989 : ℚ) / 288230376151711744, (1966059969 : ℚ) / 1152921504606846976⟩, ⟨(-72579955 : ℚ) / 72057594037927936, (580639641 : ℚ) / 576460752303423488⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state49, box49⟩

end ABCFlow.Leg8Tangent.Q0
