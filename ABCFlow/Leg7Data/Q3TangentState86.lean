/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-19048500997 : ℚ) / 72057594037927936, (304776015553 : ℚ) / 1152921504606846976⟩, ⟨(-106539377921 : ℚ) / 1152921504606846976, (53269688963 : ℚ) / 576460752303423488⟩, ⟨(-84314146597 : ℚ) / 1152921504606846976, (42157073297 : ℚ) / 576460752303423488⟩], ![⟨(-1216226122689 : ℚ) / 576460752303423488, (2432452246817 : ℚ) / 1152921504606846976⟩, ⟨(-814854534961 : ℚ) / 1152921504606846976, (814854534947 : ℚ) / 1152921504606846976⟩, ⟨(-322106882037 : ℚ) / 576460752303423488, (161053441023 : ℚ) / 288230376151711744⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state86, box86⟩

end ABCFlow.Leg7Tangent.Q3
