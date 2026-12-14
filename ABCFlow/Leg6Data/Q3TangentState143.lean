/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State143
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box143 : Fin 2 → JetChecker.Box := ![![⟨(-934855704337 : ℚ) / 1152921504606846976, (934855703281 : ℚ) / 1152921504606846976⟩, ⟨(-117811326857 : ℚ) / 576460752303423488, (14726415857 : ℚ) / 72057594037927936⟩, ⟨(-51934389635 : ℚ) / 288230376151711744, (207737558547 : ℚ) / 1152921504606846976⟩], ![⟨(-5096767581175 : ℚ) / 576460752303423488, (10193535162123 : ℚ) / 1152921504606846976⟩, ⟨(-1587239695421 : ℚ) / 1152921504606846976, (1587239695397 : ℚ) / 1152921504606846976⟩, ⟨(-327074813643 : ℚ) / 288230376151711744, (1308299254565 : ℚ) / 1152921504606846976⟩]]

def state143 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state143, box143⟩

end ABCFlow.Leg6Tangent.Q3
