/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State188
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box188 : Fin 2 → JetChecker.Box := ![![⟨(-22465396438161 : ℚ) / 1152921504606846976, (22465396445105 : ℚ) / 1152921504606846976⟩, ⟨(-2626430458943 : ℚ) / 1152921504606846976, (2626430459023 : ℚ) / 1152921504606846976⟩, ⟨(-1565609008373 : ℚ) / 1152921504606846976, (782804504169 : ℚ) / 576460752303423488⟩], ![⟨(-61361264874287 : ℚ) / 576460752303423488, (61361264876311 : ℚ) / 576460752303423488⟩, ⟨(-6539442665495 : ℚ) / 576460752303423488, (13078885331019 : ℚ) / 1152921504606846976⟩, ⟨(-7675341294075 : ℚ) / 1152921504606846976, (1918835323517 : ℚ) / 288230376151711744⟩]]

def state188 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state188, box188⟩

end ABCFlow.Leg6Tangent.Q2
