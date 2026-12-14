/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-67862488375 : ℚ) / 1152921504606846976, (67862488335 : ℚ) / 1152921504606846976⟩, ⟨(-2315593441 : ℚ) / 72057594037927936, (18524747527 : ℚ) / 576460752303423488⟩, ⟨(-53784433995 : ℚ) / 1152921504606846976, (53784433989 : ℚ) / 1152921504606846976⟩], ![⟨(-565031261543 : ℚ) / 1152921504606846976, (565031261711 : ℚ) / 1152921504606846976⟩, ⟨(-287709537633 : ℚ) / 1152921504606846976, (287709537633 : ℚ) / 1152921504606846976⟩, ⟨(-104024558269 : ℚ) / 288230376151711744, (416098233079 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state78, box78⟩

end ABCFlow.N0ReturnTangent.Q0
