/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1810072243 : ℚ) / 1152921504606846976, (1810071825 : ℚ) / 1152921504606846976⟩, ⟨(-703972469 : ℚ) / 1152921504606846976, (703972463 : ℚ) / 1152921504606846976⟩, ⟨(-573177387 : ℚ) / 1152921504606846976, (143294347 : ℚ) / 288230376151711744⟩], ![⟨(-48125195805 : ℚ) / 576460752303423488, (12031298989 : ℚ) / 144115188075855872⟩, ⟨(-8388030665 : ℚ) / 1152921504606846976, (4194015331 : ℚ) / 576460752303423488⟩, ⟨(-398551747 : ℚ) / 72057594037927936, (398551747 : ℚ) / 72057594037927936⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state56, box56⟩

end ABCFlow.Leg2Tangent.Q0
