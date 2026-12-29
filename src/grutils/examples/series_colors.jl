# Figure of the high-contrast color set (color.rst)
import GR
import GR: GRUtils
Figure((600, 150))
geoms = [GRUtils.Geometry(:bar, x=[-0.5,0.5] .+ i, y=[0,1],
    color=GRUtils.switchbytes(UInt32(GR.inqcolor(GRUtils.SERIES_COLORS[i])))) for i = 1:20]
axes = GRUtils.Axes(:axes2d, geoms, xticks=(1,1), yticks=(0,0), xlim=(0.5,20.5))
GRUtils.makeplot!(currentplot(), axes, geoms)
