# Generate the reference and the figures of the GRUtils documentation.
#
#     julia --project=<environment with GR> src/gen-grutils-rst.jl
#
# The pages in `src/grutils` are written by hand, but they include two kinds of
# generated files, which are kept under version control because the server that builds
# the documentation cannot run GR:
#
# * `src/grutils/docstrings/*.inc`: docstrings of `GR.GRUtils`, converted to reST.
#   There is one file for each directive `.. include:: docstrings/<name>.inc`. The name
#   is the name of the function, `type-<Name>` for types, and `macro-<name>` for macros.
#   A suffix (`-2`, `-3`...) selects the docstring if there is more than one.
# * `src/_static/img/grutils/*`: figures made by the examples of those docstrings
#   (`examples/docstrings` in the package GR), and by the scripts in `src/grutils/examples`.
#
# Run this script with the version of GR that corresponds to the submodule `GR.jl`.
# The video requires the major version of FFMPEG_jll that GR_jll was built with (for
# GR 0.73.31, that is FFMPEG_jll 7: `Pkg.add(name="FFMPEG_jll", version="7")`).

get!(ENV, "GKSwstype", "100") # do not open windows

using Markdown, Random
import GR
import GR: GRUtils

const FFMPEG_jll = Base.require(Base.require(GR, :GR_jll), :FFMPEG_jll)

const PAGES = joinpath(@__DIR__, "grutils")
const FIGURES = joinpath(@__DIR__, "_static", "img", "grutils")

# Examples of docstrings that do not need a figure
const WITHOUT_FIGURE = ("background",)

## Docstrings

docstrings(name::Symbol) = let docs = Docs.meta(GRUtils)[Docs.Binding(GRUtils, name)]
    [join(docs.docs[signature].text) for signature in docs.order]
end

function parsekey(key)
    m = match(r"^(type-|macro-)?(.+?)(?:-(\d+))?$", key)
    name = Symbol(m[1] == "macro-" ? "@" : "", m[2])
    return name, m[3] === nothing ? 1 : parse(Int, m[3])
end

function label(name)
    s = string(name)
    startswith(s, "@") && return "grutils-macro-" * s[2:end]
    isdefined(GRUtils, name) && getfield(GRUtils, name) isa Type && return "grutils-type-" * lowercase(s)
    return "grutils-" * replace(lowercase(s), "!" => "-in-place")
end

# Names that share the same docstring (e.g. `xlabel`, `ylabel` and `zlabel`)
function aliases(name)
    text = docstrings(name)[1]
    others = [b.var for b in keys(Docs.meta(GRUtils)) if b.mod === GRUtils && b.var !== name && docstrings(b.var)[1] == text]
    return [name; sort(others)]
end

## Conversion from Markdown to reST

const TARGETS = Set{Symbol}() # names that can be referred to

indent(s, n=3) = replace(s, r"^(?=.)"m => " "^n)

escape(s) = replace(s, r"([\\*`|]|_(?!\w))" => s"\\\1")

# Inline markup, as pairs (text, is it markup?)
inline(s::AbstractString) = (escape(replace(s, r"\s+" => " ")), false)
inline(c::Markdown.Code) = ("``$(c.code)``", true)
inline(b::Markdown.Bold) = markup(b.text, "**")
inline(i::Markdown.Italic) = markup(i.text, "*")
inline(::Markdown.LineBreak) = ("\n", false)
function inline(l::Markdown.Link)
    if startswith(l.url, "@ref")
        name = Symbol(Markdown.plaininline(l.text) |> s -> strip(s, '`'))
        name in TARGETS && return (":ref:`$name <$(label(name))>`", true)
        @warn "Reference to a name that is not in the documentation" name
        return ("``$name``", true)
    end
    return ("`$(inlines(l.text)) <$(l.url)>`__", true)
end
inline(x) = error("inline element not supported: $(typeof(x))")

# Markup cannot be nested in reST: code prevails
markup(text, mark) = any(x -> x isa Markdown.Code, text) ? (inlines(text), true) : (mark * inlines(text) * mark, true)

function inlines(content)
    out = ""
    previous = false
    for (text, ismarkup) in map(inline, content isa AbstractVector ? content : [content])
        isempty(text) && continue
        # Inline markup must be separated from the adjacent words
        if previous && occursin(r"^[^\s.,:;!?'\")\]}/>-]", text) || ismarkup && occursin(r"[^\s'\"(\[{</:-]$", out)
            out *= "\\ "
        end
        out *= text
        previous = ismarkup
    end
    return out
end

block(p::Markdown.Paragraph) = inlines(p.content)
block(h::Markdown.Header) = ".. rubric:: " * inlines(h.text)
function block(c::Markdown.Code)
    lines = split(c.code, '\n')
    # An indented list
    if isempty(c.language) && all(startswith("* "), lines)
        return blocks(Markdown.parse(c.code).content)
    end
    session = occursin(r"^julia> "m, c.code)
    return ".. code-block:: $(session ? "jlcon" : "julia")\n\n" * indent(rstrip(c.code))
end
function block(l::Markdown.List)
    marker = l.ordered == -1 ? i -> "* " : i -> "$(l.ordered + i - 1). "
    items = map(enumerate(l.items)) do (i, item)
        m = marker(i)
        m * lstrip(indent(blocks(item), length(m)))
    end
    return join(items, any(x -> length(x) > 1, l.items) ? "\n\n" : "\n")
end
function block(a::Markdown.Admonition)
    title = lowercase(a.title) == a.category ? "" : a.title
    directive = isempty(title) ? ".. $(a.category)::" : ".. admonition:: $title\n   :class: $(a.category)"
    return directive * "\n\n" * indent(blocks(a.content))
end
function block(t::Markdown.Table)
    rows = [join(((i == 1 ? "* - " : "  - ") * strip(replace(inlines(cell), '\u2063' => "")) for (i, cell) in enumerate(row)), "\n") for row in t.rows]
    return ".. list-table::\n   :header-rows: 1\n\n" * indent(join(rows, "\n"))
end
block(x) = error("block element not supported: $(typeof(x))")

blocks(content) = join(map(block, content), "\n\n")

function docstring_rst(name, n)
    content = Markdown.parse(docstrings(name)[n]).content
    signatures = split(popfirst!(content).code, '\n')
    out = ".. Generated by gen-grutils-rst.jl from the docstrings of GR.GRUtils. Do not edit.\n\n"
    if n == 1
        names = aliases(name)
        out *= ".. index::\n" * join("   single: $x (GR.GRUtils)\n" for x in names) * "\n"
        out *= join(".. _$(label(x)):\n" for x in names) * "\n"
    end
    out *= ".. describe:: " * join(signatures, "\n" * " "^14) * "\n\n"
    return out * indent(blocks(content)) * "\n"
end

## Figures

function run_example(path, output)
    code = read(path, String)
    if endswith(output, ".webm")
        code = replace(code, "video(\"webm\")" => "videofile($(repr(output)), true)")
    end
    sandbox = Module()
    Core.eval(sandbox, :(using GR.GRUtils, Printf, Random))
    Random.seed!(111)
    GRUtils.Figure()
    Base.include_string(sandbox, code, path)
    if !endswith(output, ".webm")
        fullsize = tempname() * ".png"
        GRUtils.savefig(fullsize)
        run(`$(FFMPEG_jll.ffmpeg()) -v error -y -i $fullsize -vf scale=1200:-1:flags=area $output`)
    end
    # Restore the default colors
    GRUtils.colormap("viridis")
    GRUtils.colorscheme("none")
    return nothing
end

function main()
    pages = filter(endswith(".rst"), readdir(PAGES; join=true))
    keys = unique(m[1] for page in pages for m in eachmatch(r"^\.\. include:: docstrings/(\S+)\.inc$"m, read(page, String)))
    for key in keys
        union!(TARGETS, aliases(parsekey(key)[1]))
    end
    mkpath(joinpath(PAGES, "docstrings"))
    mkpath(FIGURES)
    examples = joinpath(pkgdir(GR), "examples", "docstrings")
    for key in keys
        rst = docstring_rst(parsekey(key)...)
        example = joinpath(examples, "$key.jl")
        if isfile(example) && !(key in WITHOUT_FIGURE)
            run_example(example, joinpath(FIGURES, "$key.png"))
            rst *= "\n.. image:: /_static/img/grutils/$key.png\n   :alt: Figure made by the example of $key\n"
        end
        write(joinpath(PAGES, "docstrings", "$key.inc"), rst)
    end
    for example in filter(endswith(".jl"), readdir(joinpath(PAGES, "examples"); join=true))
        name = first(splitext(basename(example)))
        run_example(example, joinpath(FIGURES, name * (occursin("video(", read(example, String)) ? ".webm" : ".png")))
    end
    println("$(length(keys)) docstrings of GR $(pkgversion(GR)) converted")
end

abspath(PROGRAM_FILE) == @__FILE__() && main()
