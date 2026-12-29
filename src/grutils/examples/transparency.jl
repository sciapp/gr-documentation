# Figure of the levels of transparency (color.rst)
import GR: GRUtils
Figure((600, 150))
geoms = [GRUtils.Geometry(:bar, x=[-0.5,0.5] .+ i, y=[0,1],
    color=0xcb3c33, alpha=1-(i-1)/10) for i = 1:11]
axes = GRUtils.Axes(:axes2d, geoms, xticks=(1,1), yticks=(0,0),
    xticklabels=x->repr(1-(x-1)/10, context=:compact=>true), xlim=(0.5,11.5), grid=false)
GRUtils.makeplot!(currentplot(), axes, geoms)
