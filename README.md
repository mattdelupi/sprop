# CFD Simulation of a Rocket Nozzle using Ansys Fluent

Showcase of a CFD analysis of a rocket nozzle using Ansys Fluent. For additional information see `Presentation.pdf`.

## Prepare the geometry

Use the `SLBellNozzle.m` MATLAB script to generate the geometry of the bell nozzle to simulate for desired input data. Its output file `SLBellNozzle.xlsx` can be used to design the `SLversion.CATPart` in CATIA V5, and the `ansys/geometry.agdb` in Ansys Design Modeler.

![SLversionH](./docs/SLversionH.png)

## Generate the mesh

Using Ansys Meshing and the Design Modeler geometry file one can generate the mesh file `ansys/mesh.msh` to then carry out the CFD analysis.

![SLMESH](./docs/SLMESH.png)

## Results

![SLMACH](./docs(SLMACH.png)
![SLTEMPERATURE](./docs/SLTEMPERATURE.png)
![SLMACHXY](./docs/SLMACHXY.png)
![SLHEATTRANSFXY](./docs/SLHEATTRANSFXY.png)
