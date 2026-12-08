/-
Copyright (c) 2026 Etienne Marion. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Etienne Marion
-/

import VersoManual
import Phrasebook.Meta.Lean
import Mathlib

open Verso.Genre Manual

open Verso.Genre.Manual.InlineLean

open Phrasebook

set_option pp.rawOnError true

#doc (Manual) "Probability" =>

We describe Mathlib's basic tools for probability theory in the sections below.

# Probability space

To introduce a measurable space equipped with a probability measure, here is what one should do:
```lean
variable {Ω : Type*} {mΩ : MeasurableSpace Ω}
  {P : MeasureTheory.Measure Ω}
  [MeasureTheory.IsProbabilityMeasure P]
```
Note that the `σ`-algebra {lean}`mΩ` should be introduced as an implicit argument
(with `{}` binders) rather than as a typeclass argument (with `[]` binders).

# Random variables

Consider a measurable space:
```lean
variable {𝓧 : Type*} [MeasurableSpace 𝓧]
```
To define an {lean}`𝓧`-valued random variable over the space {lean}`Ω`, one should write
```lean
variable {X : Ω → 𝓧} (hX : AEMeasurable X P)
```
This means that `X` is a function from `Ω` to `𝓧` that is almost surely equal to a measurable
function.

# Law of a random variable

The law of the random variable {lean}`X` is the pushforward of the underlying probability measure
{lean}`P` by the map {lean}`X`, and can be spelled as {lean}`P.map X`.

Assume now that {lean}`𝓧` is endowed with a measure `μ`.
```lean
variable {𝓧 : Type*} {m𝓧 : MeasurableSpace 𝓧}
  {μ : MeasureTheory.Measure 𝓧} {X : Ω → 𝓧}
```
To state that the law of {lean}`X` is given by {lean}`μ`, write
{lean}`ProbabilityTheory.HasLaw X μ P`. This bundles the measurability assumption on {lean}`X`
and the fact that the pushforward measure is equal to {lean}`μ`, as follows:
```lean
example (hX : ProbabilityTheory.HasLaw X μ P) :
    AEMeasurable X P := hX.aemeasurable

example (hX : ProbabilityTheory.HasLaw X μ P) :
    P.map X = μ := hX.map_eq
```
