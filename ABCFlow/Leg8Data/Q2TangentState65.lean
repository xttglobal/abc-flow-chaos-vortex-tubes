/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-6655257031 : ℚ) / 576460752303423488, (831907041 : ℚ) / 72057594037927936⟩, ⟨(-6352547827 : ℚ) / 576460752303423488, (3176273911 : ℚ) / 288230376151711744⟩, ⟨(-11196664891 : ℚ) / 1152921504606846976, (11196664889 : ℚ) / 1152921504606846976⟩], ![⟨(-13465815977 : ℚ) / 72057594037927936, (215453055177 : ℚ) / 1152921504606846976⟩, ⟨(-96199590751 : ℚ) / 1152921504606846976, (12024948843 : ℚ) / 144115188075855872⟩, ⟨(-21088802837 : ℚ) / 288230376151711744, (42177605673 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state65, box65⟩

end ABCFlow.Leg8Tangent.Q2
