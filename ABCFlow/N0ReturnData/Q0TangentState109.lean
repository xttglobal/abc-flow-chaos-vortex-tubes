/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-83902856785 : ℚ) / 288230376151711744, (335611427061 : ℚ) / 1152921504606846976⟩, ⟨(-151822834545 : ℚ) / 576460752303423488, (151822834549 : ℚ) / 576460752303423488⟩, ⟨(-131247430607 : ℚ) / 576460752303423488, (262494861201 : ℚ) / 1152921504606846976⟩], ![⟨(-1260129090487 : ℚ) / 576460752303423488, (315032272663 : ℚ) / 144115188075855872⟩, ⟨(-501243445007 : ℚ) / 288230376151711744, (1002486890015 : ℚ) / 576460752303423488⟩, ⟨(-411862048117 : ℚ) / 288230376151711744, (51482756015 : ℚ) / 36028797018963968⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state109, box109⟩

end ABCFlow.N0ReturnTangent.Q0
