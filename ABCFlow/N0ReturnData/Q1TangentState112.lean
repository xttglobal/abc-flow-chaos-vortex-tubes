/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-194426604643 : ℚ) / 576460752303423488, (388853209759 : ℚ) / 1152921504606846976⟩, ⟨(-121599799319 : ℚ) / 288230376151711744, (486399197285 : ℚ) / 1152921504606846976⟩, ⟨(-198214521237 : ℚ) / 576460752303423488, (198214521223 : ℚ) / 576460752303423488⟩], ![⟨(-173527732829 : ℚ) / 72057594037927936, (1388221862953 : ℚ) / 576460752303423488⟩, ⟨(-3152482036765 : ℚ) / 1152921504606846976, (3152482036759 : ℚ) / 1152921504606846976⟩, ⟨(-1244926514937 : ℚ) / 576460752303423488, (622463257475 : ℚ) / 288230376151711744⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state112, box112⟩

end ABCFlow.N0ReturnTangent.Q1
