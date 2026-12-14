/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-788650656495 : ℚ) / 576460752303423488, (1577301312969 : ℚ) / 1152921504606846976⟩, ⟨(-61147064113 : ℚ) / 72057594037927936, (978353025783 : ℚ) / 1152921504606846976⟩, ⟨(-372482712055 : ℚ) / 1152921504606846976, (186241356019 : ℚ) / 576460752303423488⟩], ![⟨(-10310248620161 : ℚ) / 1152921504606846976, (10310248620347 : ℚ) / 1152921504606846976⟩, ⟨(-194724640481 : ℚ) / 36028797018963968, (6231188495421 : ℚ) / 1152921504606846976⟩, ⟨(-583088483879 : ℚ) / 288230376151711744, (1166176967765 : ℚ) / 576460752303423488⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state118, box118⟩

end ABCFlow.N0ReturnTangent.Q0
