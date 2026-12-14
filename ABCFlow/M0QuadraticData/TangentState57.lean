/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State57
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-29722303739 : ℚ) / 1152921504606846976, (3715287847 : ℚ) / 144115188075855872⟩, ⟨(-10458829045 : ℚ) / 1152921504606846976, (10458829037 : ℚ) / 1152921504606846976⟩, ⟨(-4288613617 : ℚ) / 576460752303423488, (4288613617 : ℚ) / 576460752303423488⟩], ![⟨(-890871755773 : ℚ) / 576460752303423488, (55679484687 : ℚ) / 36028797018963968⟩, ⟨(-1125980767 : ℚ) / 9007199254740992, (72062769087 : ℚ) / 576460752303423488⟩, ⟨(-27951322077 : ℚ) / 288230376151711744, (27951322077 : ℚ) / 288230376151711744⟩]]

def state57 : QuadraticTangentState := ⟨M0QuadraticTrace.state57, box57⟩

end ABCFlow.M0QuadraticTangentTrace
