/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5004031882063 : ℚ) / 1152921504606846976, (2502015940701 : ℚ) / 576460752303423488⟩, ⟨(-643306152535 : ℚ) / 1152921504606846976, (80413269067 : ℚ) / 144115188075855872⟩, ⟨(-174290314667 : ℚ) / 1152921504606846976, (43572578669 : ℚ) / 288230376151711744⟩], ![⟨(-17551778476253 : ℚ) / 576460752303423488, (35103556952911 : ℚ) / 1152921504606846976⟩, ⟨(-2211280702921 : ℚ) / 576460752303423488, (2211280702929 : ℚ) / 576460752303423488⟩, ⟨(-589341457599 : ℚ) / 576460752303423488, (589341457605 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state128, box128⟩

end ABCFlow.Leg2Tangent.Q0
