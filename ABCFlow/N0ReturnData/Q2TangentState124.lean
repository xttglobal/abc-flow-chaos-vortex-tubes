/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-4136610911023 : ℚ) / 1152921504606846976, (4136610909309 : ℚ) / 1152921504606846976⟩, ⟨(-108246763019 : ℚ) / 144115188075855872, (865974104153 : ℚ) / 1152921504606846976⟩, ⟨(-33866878681 : ℚ) / 144115188075855872, (135467514721 : ℚ) / 576460752303423488⟩], ![⟨(-1680066671453 : ℚ) / 72057594037927936, (26881066743927 : ℚ) / 1152921504606846976⟩, ⟨(-5519784693637 : ℚ) / 1152921504606846976, (1379946173407 : ℚ) / 288230376151711744⟩, ⟨(-1699952122387 : ℚ) / 1152921504606846976, (849976061191 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state124, box124⟩

end ABCFlow.N0ReturnTangent.Q2
