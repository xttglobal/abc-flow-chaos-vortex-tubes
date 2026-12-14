/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-339414296421 : ℚ) / 1152921504606846976, (339414294995 : ℚ) / 1152921504606846976⟩, ⟨(-306422684121 : ℚ) / 1152921504606846976, (306422684129 : ℚ) / 1152921504606846976⟩, ⟨(-33092442219 : ℚ) / 144115188075855872, (66184884437 : ℚ) / 288230376151711744⟩], ![⟨(-638883199555 : ℚ) / 288230376151711744, (2555532798753 : ℚ) / 1152921504606846976⟩, ⟨(-507498064467 : ℚ) / 288230376151711744, (2029992257865 : ℚ) / 1152921504606846976⟩, ⟨(-1667247080125 : ℚ) / 1152921504606846976, (1667247080121 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state109, box109⟩

end ABCFlow.N0ReturnTangent.Q2
