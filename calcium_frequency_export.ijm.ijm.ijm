// choose file
path = File.openDialog("Select a .czi file");
if (path == "") exit();

// import .czi via Bio-Formats
run("Bio-Formats Importer", "open=[" + path + "] autoscale");

// get filename and folder
name = getTitle();
dot = lastIndexOf(name, ".");
if (dot != -1)
    name = substring(name, 0, dot);

folder = getDirectory("image");

// clear previous results
run("Clear Results");

// continue workflow
run("Brightness/Contrast...");
setTool("elliptical");
waitForUser("Draw an elliptical ROI and then click OK.");

run("Plot Z-axis Profile");

// send values to Results table
Plot.showValues();

// save CSV
outputPath = folder + name + "_Zprofile.csv";
saveAs("results", outputPath);