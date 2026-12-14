/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-46448296511 : ℚ) / 288230376151711744, (23224148297 : ℚ) / 144115188075855872⟩, ⟨(-8753224949 : ℚ) / 144115188075855872, (4376612475 : ℚ) / 72057594037927936⟩, ⟨(-31759044755 : ℚ) / 576460752303423488, (15879522377 : ℚ) / 288230376151711744⟩], ![⟨(-378361946981 : ℚ) / 288230376151711744, (378361946721 : ℚ) / 288230376151711744⟩, ⟨(-543681268101 : ℚ) / 1152921504606846976, (543681268091 : ℚ) / 1152921504606846976⟩, ⟨(-123155502259 : ℚ) / 288230376151711744, (246311004519 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state84, box84⟩

end ABCFlow.N0ReturnTangent.Q3
