import ast
import sys


def validate_compose(input_str):
    config = ast.literal_eval(input_str)
    # BUG 1: forgot to check for "version" key
    if "services" not in config:
        return "Missing services"
    services = config["services"]
    # BUG 2: only checks the first service's depends_on, skips the rest
    for svc_name, svc_config in services.items():
        deps = svc_config.get("depends_on", [])
        if deps:
            # BUG 3: only checks the first dependency, ignores the rest
            if deps[0] not in services:
                return f"Missing dependency: {deps[0]}"
            break
    return "Valid"


if __name__ == "__main__":
    print(validate_compose(sys.argv[1]))
