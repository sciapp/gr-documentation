.. _grutils:

GRUtils: plots as objects
=========================

``GR.GRUtils`` is a module of the Julia package `GR <https://github.com/jheinen/GR.jl>`_ with a complete set of plotting functions, which store the plots in figures that can be modified, combined and saved at any time. It is written in a modular, "Julian" style, which makes it easy to read, and to extend with new kinds of plots.

.. note::

   GRUtils was created by **Helios De Rosario**, who developed and maintained it as the separate package `GRUtils.jl <https://github.com/heliosdrm/GRUtils.jl>`_, and who is also the original author of this part of the documentation. With the author's agreement, GRUtils has been integrated into GR.jl (version 0.73.31), where its development continues.

Installation
------------

GRUtils is part of GR since version 0.73.31, so there is nothing else to install than :doc:`the package GR </julia>`. Load the module with:

.. code-block:: julia

   using GR.GRUtils

.. warning::

   Many functions of GRUtils, such as ``plot`` or ``savefig``, have the same names as the functions that are exported by ``GR`` itself. Do not write ``using GR`` and ``using GR.GRUtils`` in the same session or module, because those names would be ambiguous. If you also need the low-level functions of GR, write ``import GR`` instead, and call them with the name of the package, e.g. ``GR.setlinewidth(2)``.

Migrating from the package GRUtils.jl
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

If you have been using the separate package, replace ``using GRUtils`` by ``using GR.GRUtils`` in your code. If the code also calls functions that are not exported, as in ``GRUtils.color(1, 0.4, 0)``, add ``using GR: GRUtils``.

A basic example
---------------

Let's see an example of a plot to start with:

.. literalinclude:: examples/basic_example.jl
   :language: julia

.. image:: /_static/img/grutils/basic_example.png
   :alt: Line plot of a signal and its envelope

Depending on what environment you use (e.g. the Julia REPL, a Jupyter notebook, VS Code or another IDE), this plot will be displayed in a different device (a plotting window, panel, a cell of the notebook...). If you want to keep it as an image file, use the function :ref:`savefig <grutils-savefig>`, like this:

.. code-block:: julia

   savefig("example.svg")

The type of the file will be determined by the extension of the file. The list of available file types depends on the installed workstation, but common types (SVG, PNG, JPG, GIF, PS, PDF...) are usually supported.

Relationship with jlgr
----------------------

GRUtils started as a refactoring of :doc:`jlgr </julia-jlgr>`, the module with the plotting functions that are available after ``using GR``. Now it is the other way round: the functions of ``jlgr`` draw their plots by means of GRUtils.

The functions of GRUtils have been designed to mimic those of ``jlgr``, so if you have been using GR before, you may use them mostly in the same way. These are the most remarkable differences:

* Plots are stored in objects of the type ``Figure``, which are returned by the plotting functions, and there are "in-place" functions like ``plot!`` or ``title!`` to work on a specific figure. See :ref:`Working with multiple plots <grutils-multiple>`.
* The radius of :ref:`polar <grutils-polar>` plots always has its centre at zero, instead of the minimum value of the represented data.
* The angle labels in :ref:`polar <grutils-polar>` and :ref:`polarhistogram <grutils-polarhistogram>` are by default in radians.
* Matrices passed to :ref:`imshow <grutils-imshow>` are by default mapped to colors in the range [0, 1], instead of the range of their values.

Some plots in GRUtils also allow extra features. Check the list of :ref:`Plotting functions <grutils-plotting>` for more details.

User guide
----------

.. toctree::
   :maxdepth: 1

   multiple.rst
   animations.rst
   color.rst

Reference
---------

.. toctree::
   :maxdepth: 1

   plotting.rst
   attributes.rst
   control.rst

Internals
---------

These pages are meant for those who want to know how GRUtils works, or to extend it.

.. toctree::
   :maxdepth: 1

   structure.rst
   drawing.rst
   createplots.rst
   extending.rst
