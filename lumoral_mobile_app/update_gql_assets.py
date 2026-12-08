import os

graphql_files = []

# read all the .graphql file in the lib directory
for root, dirs, files in os.walk("./lib"):
    for file in files:
        if file.endswith(".graphql"):
            rel_path = os.path.join(root, file)[2:]
            graphql_files.append(rel_path)

# read pubspec.yaml
with open("pubspec.yaml", "r") as f:
    pubspec = f.readlines()

asset_index = next((i for i, line in enumerate(pubspec) if "assets:" in line), None)

# if assets exists; remove all lines with .graphql
if asset_index is not None:
    pubspec = [line for line in pubspec if not line.strip().endswith(".graphql")]
# if not, add the assets. shouldn't trigger because we already have it but just in case
else:
    asset_index = len(pubspec) - 1
    pubspec.append("assets:\n")

# add all the new assets
for file in graphql_files:
    # not sure there's a better way to add spaces before the "-" since its yaml
    pubspec.insert(asset_index + 1, "    - " + file + "\n")

# write to pubspec.yaml
with open("pubspec.yaml", "w") as f:
    f.writelines(pubspec)
