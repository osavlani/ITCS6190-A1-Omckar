## Containerization A1

The stack runs a Postgres database that holds the stored trips data.
That data is then acted on by a python script, in this case to build a summary of the data: the total number of trips, the average fare per city (two decimals) and the top trips by minutes.

## Project Structure

To run the stack, you need main.py and dockerfile in app folder (py env)
You need an sql file (database) and another docker file in db folder (postgres env)
You need a compose.yml file in the root directory to help the build with instructions mentioned in it.
out folder is made to collect output from any or all runs.

## Commands

After setting up, one shot build command (run it from the root directory):
```bash
docker compose up --build
```

The app prints the summary and exits with code 0. The database keeps running until you stop the stack.

To stop:
```bash
docker compose down -v
```

`-v` also removes the database volume, so the next run starts from fresh data.

Clean up command:
```bash
rm -rf out && mkdir -p out
```

## Troubleshooting

Docker daemon/engine should be started before composing
make sure files follow subfolder hierarchy
make sure file naming is done right

If you see `Waiting for database...` a few times, that is normal while Postgres starts. The app tries 10 times, 2 seconds apart. If it ends with `Failed to connect to Postgres`, run `docker compose logs db` and check that the user, password and database name match the ones in compose.yml.

If docker does not recognize `--build` after copying the command, the two hyphens were probably turned into an en-dash by a document or PDF. Type them again as plain hyphens.

If `out/summary.json` is missing, make sure the out folder exists (`mkdir -p out`) and run the stack again.

If old data still shows up after changing the database files, run `docker compose down -v` and then `docker compose up --build`.

## Output

Outputs are written in out folder in summary.json file. The same summary is also printed in the terminal.

eg output:
```json
{
  "total_trips": 6,
  "avg_fare_by_city": [
    {
      "city": "Austin",
      "avg_fare": 20.53
    },
    {
      "city": "Chicago",
      "avg_fare": 19.08
    },
    {
      "city": "Seattle",
      "avg_fare": 20.73
    }
  ],
  "top_by_minutes": [
    {
      "city": "Seattle",
      "minutes": 30,
      "fare": 31.85
    },
    {
      "city": "Austin",
      "minutes": 25,
      "fare": 26.95
    },
    {
      "city": "Chicago",
      "minutes": 23,
      "fare": 22.4
    },
    {
      "city": "Chicago",
      "minutes": 14,
      "fare": 15.75
    },
    {
      "city": "Austin",
      "minutes": 13,
      "fare": 14.1
    },
    {
      "city": "Seattle",
      "minutes": 8,
      "fare": 9.6
    }
  ]
}
```

APP_TOP_N is the environment variable that sets how many top trips are listed in top_by_minutes (this example run returned 6).