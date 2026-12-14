/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-39466897571 : ℚ) / 1152921504606846976, (39466897907 : ℚ) / 1152921504606846976⟩, ⟨(-36927175031 : ℚ) / 1152921504606846976, (36927175047 : ℚ) / 1152921504606846976⟩, ⟨(-4506740399 : ℚ) / 144115188075855872, (18026961593 : ℚ) / 576460752303423488⟩], ![⟨(-86777960261 : ℚ) / 288230376151711744, (347111841483 : ℚ) / 1152921504606846976⟩, ⟨(-143925165685 : ℚ) / 576460752303423488, (71962582843 : ℚ) / 288230376151711744⟩, ⟨(-2183278009 : ℚ) / 9007199254740992, (34932448145 : ℚ) / 144115188075855872⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state75, box75⟩

end ABCFlow.N0ReturnTangent.Q1
