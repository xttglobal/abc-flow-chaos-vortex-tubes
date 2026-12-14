/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-577008481 : ℚ) / 72057594037927936, (2308033763 : ℚ) / 288230376151711744⟩, ⟨(-4969593321 : ℚ) / 1152921504606846976, (4969593321 : ℚ) / 1152921504606846976⟩, ⟨(-2875744713 : ℚ) / 576460752303423488, (359468089 : ℚ) / 72057594037927936⟩], ![⟨(-236791762093 : ℚ) / 1152921504606846976, (236791764375 : ℚ) / 1152921504606846976⟩, ⟨(-44663771225 : ℚ) / 1152921504606846976, (44663771231 : ℚ) / 1152921504606846976⟩, ⟨(-12712821847 : ℚ) / 288230376151711744, (50851287389 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state62, box62⟩

end ABCFlow.Leg7Tangent.Q3
