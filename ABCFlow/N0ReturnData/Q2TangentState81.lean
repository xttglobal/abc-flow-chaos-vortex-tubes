/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-112934199177 : ℚ) / 1152921504606846976, (112934198285 : ℚ) / 1152921504606846976⟩, ⟨(-49224666827 : ℚ) / 1152921504606846976, (49224666823 : ℚ) / 1152921504606846976⟩, ⟨(-33356157867 : ℚ) / 576460752303423488, (66712315733 : ℚ) / 1152921504606846976⟩], ![⟨(-925063494993 : ℚ) / 1152921504606846976, (925063495323 : ℚ) / 1152921504606846976⟩, ⟨(-191163652025 : ℚ) / 576460752303423488, (382327304049 : ℚ) / 1152921504606846976⟩, ⟨(-8080920407 : ℚ) / 18014398509481984, (64647363257 : ℚ) / 144115188075855872⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state81, box81⟩

end ABCFlow.N0ReturnTangent.Q2
