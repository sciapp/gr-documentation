.. _grutils-attributes:

Plot attributes
===============

The following functions can be used to modify existing plots, adding titles and other textual guides, changing their dimensions, colors, etc.

The majority of those attributes can also be defined at the time of the creation of the plot, adding a keyword argument with the name of the corresponding function and the value of its argument, e.g. ``plot(x, y, grid=false)``. That option is commented in the descriptions of the functions that support it.

.. admonition:: Texts with LaTeX expressions
   :class: tip

   Attributes with text like titles, axis guides and legends accept strings with UTF-8 characters and LaTeX expressions. The package `LaTeXStrings <https://github.com/stevengj/LaTeXStrings.jl/>`__ can be used to reduce the burden of writing escape sequences in LaTeX expressions.

Titles
------

.. include:: docstrings/title.inc

Axis guides
-----------

.. include:: docstrings/grid.inc

.. include:: docstrings/xlabel.inc

.. include:: docstrings/xticks.inc

.. include:: docstrings/xticklabels.inc

Axis dimensions
---------------

.. include:: docstrings/xlim.inc

.. include:: docstrings/aspectratio.inc

.. include:: docstrings/zoom.inc

.. include:: docstrings/panzoom.inc

3-D views
---------

.. include:: docstrings/viewpoint.inc

.. include:: docstrings/rotate.inc

.. include:: docstrings/tilt.inc

.. include:: docstrings/movefocus.inc

.. include:: docstrings/turncamera.inc

Axis scales
-----------

.. include:: docstrings/xflip.inc

.. include:: docstrings/xlog.inc

.. include:: docstrings/radians.inc

Geometry guides
---------------

.. include:: docstrings/legend.inc

.. include:: docstrings/geometrykinds.inc

.. include:: docstrings/colorbar.inc

Colors
------

.. include:: docstrings/background.inc

.. include:: docstrings/background!.inc

.. include:: docstrings/colormap.inc

.. include:: docstrings/colormap!.inc

.. include:: docstrings/colorscheme.inc

.. include:: docstrings/colorscheme!.inc
