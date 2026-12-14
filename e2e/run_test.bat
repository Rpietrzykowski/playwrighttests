#enviroment tag
set env=%1

set tag=%2

set COMMON_CONFIG_FILE=env/common.env
set NODE_ENV=%env%

npm run cucumber:%env% -- --profile %tag% || npm run postcucumber

if "%tag%"=="dryrun" npm run check:dryrun
