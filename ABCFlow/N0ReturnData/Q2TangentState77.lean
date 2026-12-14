/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-7230161701 : ℚ) / 144115188075855872, (7230161611 : ℚ) / 144115188075855872⟩, ⟨(-9269605097 : ℚ) / 288230376151711744, (9269605095 : ℚ) / 288230376151711744⟩, ⟨(-1505972635 : ℚ) / 36028797018963968, (24095562159 : ℚ) / 576460752303423488⟩], ![⟨(-488338082851 : ℚ) / 1152921504606846976, (488338083117 : ℚ) / 1152921504606846976⟩, ⟨(-2257179239 : ℚ) / 9007199254740992, (144459471297 : ℚ) / 576460752303423488⟩, ⟨(-373836218821 : ℚ) / 1152921504606846976, (186918109413 : ℚ) / 576460752303423488⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state77, box77⟩

end ABCFlow.N0ReturnTangent.Q2
