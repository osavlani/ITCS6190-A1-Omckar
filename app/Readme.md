## Containerization A1

The stack runs postgres sql to access stored data in a database.
That data is then acted on by a python script, in this case to buid a summary of the data.

## Project Structure

To run the stack, you need main.py and dockerfile in app folder (py env)
You need an sql file (database) and another docker file in db folder (postgres env)
You need a compose.yml file in the root directory to help the build with instrictions mentioned in it.
out folder is made to collect output from any or all runs.

## Commands

After setting up, one shot build command:
```bash
docker compose up --build
```

To stop:
```bash
docker compose down -v
```

Clean up command:
```bash
rm -rf out && mkdir -p out
```

## Troubleshooting

Docker daemon/engine should be started before composing
make sure files follow subfolder hierarchy
make sure file naming is done right

## Output

Ouputs are written in out folder in summary.json file.

eg output:
```json
{
  "city": "Austin",
  "minutes": 13,
  "fare": 14.1
}
```