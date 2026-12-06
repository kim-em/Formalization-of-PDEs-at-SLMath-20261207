module

public meta import VersoSlides
public meta import Verso.Doc.Elab

open Lean Verso Doc Elab ArgParse

/-! The `evidence` role used on the "One theorem" slide in `Slides.lean`.

`{evidence "warsaw-circle" "https://…"}[Warsaw circle]` renders "Warsaw circle" as a link to the
URL. In the HTML deck, hovering or focusing the link also shows `images/evidence/warsaw-circle.png`.
The PDF can't hover, so there the link is what remains. -/

public meta structure EvidenceArgs where
  /-- Screenshot name, without directory or `.png`, in `images/evidence/`. -/
  screenshot : String
  url : String

section
variable [Monad m] [MonadInfoTree m] [MonadResolveName m] [MonadEnv m] [MonadError m]
  [MonadLiftT CoreM m] [MonadLog m] [AddMessageContext m] [MonadOptions m]

public meta instance : FromArgs EvidenceArgs m where
  fromArgs := EvidenceArgs.mk <$> .positional `screenshot .string <*> .positional `url .string
end

@[role]
public meta def evidence : RoleExpanderOf EvidenceArgs
  | args, stxs => do
    let contents ← stxs.mapM elabInline
    let crop := Lean.Html.raw
      s!"<span class=\"evidence-crop\" role=\"tooltip\"><img src=\"images/evidence/{args.screenshot}.png\" alt=\"\"></span>"
    ``(Verso.Doc.Inline.other (VersoSlides.InlineExt.styled #[("class", "evidence")])
        #[Verso.Doc.Inline.link #[$contents,*] $(quote args.url),
          Verso.Doc.Inline.other (VersoSlides.InlineExt.ofHtml $(quote crop)) #[]])
