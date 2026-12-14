/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-291252545 : ℚ) / 72057594037927936, (2330020333 : ℚ) / 576460752303423488⟩, ⟨(-819423951 : ℚ) / 288230376151711744, (1638847919 : ℚ) / 576460752303423488⟩, ⟨(-764776611 : ℚ) / 576460752303423488, (1529553203 : ℚ) / 1152921504606846976⟩], ![⟨(-89058159805 : ℚ) / 1152921504606846976, (89058159759 : ℚ) / 1152921504606846976⟩, ⟨(-52309353103 : ℚ) / 1152921504606846976, (52309353097 : ℚ) / 1152921504606846976⟩, ⟨(-12215414751 : ℚ) / 576460752303423488, (24430829499 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state83, box83⟩

end ABCFlow.Leg6Tangent.Q0
