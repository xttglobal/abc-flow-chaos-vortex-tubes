/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-39399016739 : ℚ) / 288230376151711744, (157596066891 : ℚ) / 1152921504606846976⟩, ⟨(-61922807 : ℚ) / 1125899906842624, (63408954371 : ℚ) / 1152921504606846976⟩, ⟨(-32634690863 : ℚ) / 576460752303423488, (65269381721 : ℚ) / 1152921504606846976⟩], ![⟨(-80124703663 : ℚ) / 72057594037927936, (1281995258875 : ℚ) / 1152921504606846976⟩, ⟨(-122668248003 : ℚ) / 288230376151711744, (490672992011 : ℚ) / 1152921504606846976⟩, ⟨(-504445971737 : ℚ) / 1152921504606846976, (504445971741 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state83, box83⟩

end ABCFlow.N0ReturnTangent.Q0
