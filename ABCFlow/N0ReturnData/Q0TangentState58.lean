/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-829108777 : ℚ) / 288230376151711744, (1658217509 : ℚ) / 576460752303423488⟩, ⟨(-1552450065 : ℚ) / 1152921504606846976, (1552450065 : ℚ) / 1152921504606846976⟩, ⟨(-1353256305 : ℚ) / 1152921504606846976, (1353256305 : ℚ) / 1152921504606846976⟩], ![⟨(-129728077029 : ℚ) / 1152921504606846976, (64864038735 : ℚ) / 576460752303423488⟩, ⟨(-1948431799 : ℚ) / 144115188075855872, (15587454397 : ℚ) / 1152921504606846976⟩, ⟨(-13166321039 : ℚ) / 1152921504606846976, (822895065 : ℚ) / 72057594037927936⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state58, box58⟩

end ABCFlow.N0ReturnTangent.Q0
