/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-537427298091 : ℚ) / 1152921504606846976, (537427298825 : ℚ) / 1152921504606846976⟩, ⟨(-105593186953 : ℚ) / 576460752303423488, (52796593479 : ℚ) / 288230376151711744⟩, ⟨(-90002880979 : ℚ) / 1152921504606846976, (90002880977 : ℚ) / 1152921504606846976⟩], ![⟨(-1056847772763 : ℚ) / 288230376151711744, (2113695544367 : ℚ) / 576460752303423488⟩, ⟨(-1436261698595 : ℚ) / 1152921504606846976, (1436261698591 : ℚ) / 1152921504606846976⟩, ⟨(-577424158121 : ℚ) / 1152921504606846976, (72178019765 : ℚ) / 144115188075855872⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state103, box103⟩

end ABCFlow.N0ReturnTangent.Q3
