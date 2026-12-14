/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-20759693 : ℚ) / 576460752303423488, (20759735 : ℚ) / 576460752303423488⟩, ⟨(-5651741 : ℚ) / 576460752303423488, (1412935 : ℚ) / 144115188075855872⟩, ⟨(-6171583 : ℚ) / 1152921504606846976, (6171583 : ℚ) / 1152921504606846976⟩], ![⟨(-406209653 : ℚ) / 72057594037927936, (1624838633 : ℚ) / 288230376151711744⟩, ⟨(-1155074973 : ℚ) / 1152921504606846976, (1155074981 : ℚ) / 1152921504606846976⟩, ⟨(-371325589 : ℚ) / 1152921504606846976, (371325587 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state40, box40⟩

end ABCFlow.Leg3Tangent.Q1
