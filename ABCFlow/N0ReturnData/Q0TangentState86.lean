/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-122850512477 : ℚ) / 576460752303423488, (245701024863 : ℚ) / 1152921504606846976⟩, ⟨(-37763207791 : ℚ) / 576460752303423488, (2360200487 : ℚ) / 36028797018963968⟩, ⟨(-13719096575 : ℚ) / 288230376151711744, (27438193147 : ℚ) / 576460752303423488⟩], ![⟨(-994637575003 : ℚ) / 576460752303423488, (994637575193 : ℚ) / 576460752303423488⟩, ⟨(-583805321615 : ℚ) / 1152921504606846976, (291902660807 : ℚ) / 576460752303423488⟩, ⟨(-211879373379 : ℚ) / 576460752303423488, (423758746761 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state86, box86⟩

end ABCFlow.N0ReturnTangent.Q0
