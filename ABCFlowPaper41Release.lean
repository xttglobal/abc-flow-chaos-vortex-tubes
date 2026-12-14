/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankASymmetryGroup
import ABCFlow.BankASymmetryArcs
import ABCFlow.BankATorusTrajectories
import ABCFlow.BankAUniformManifoldAngles
import ABCFlow.BankASampleAngles
import ABCFlow.HyperbolicWideUniqueness
import ABCFlow.CoreIOriginalBoxStatement
import ABCFlow.CoreIIOriginalBoxStatement
import ABCFlow.KAMCoreILiteralTwist
import ABCFlow.KAMCoreIILiteralTwist
import ABCFlow.KAMLiteralSpectralGaps

/-! Complete theorem entrypoint for Theorems B and C of the paper: certified
periodic orbits with physical KAM families, and heteroclinic transversality.
Theorem A has a separate entrypoint, ABCFlowPaper1Release. The environments
share identical field and flow artifacts but use distinct historical
interfaces named ABCFlow.CompactReturnData. -/
