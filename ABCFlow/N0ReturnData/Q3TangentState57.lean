/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-40398235 : ℚ) / 18014398509481984, (1292743725 : ℚ) / 576460752303423488⟩, ⟨(-280023057 : ℚ) / 288230376151711744, (1120092235 : ℚ) / 1152921504606846976⟩, ⟨(-940330065 : ℚ) / 1152921504606846976, (940330065 : ℚ) / 1152921504606846976⟩], ![⟨(-14131540581 : ℚ) / 144115188075855872, (56526161649 : ℚ) / 576460752303423488⟩, ⟨(-11758884825 : ℚ) / 1152921504606846976, (5879442407 : ℚ) / 576460752303423488⟩, ⟨(-9424260623 : ℚ) / 1152921504606846976, (9424260625 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state57, box57⟩

end ABCFlow.N0ReturnTangent.Q3
