import ast
import sys


def validate_compose(input_str):
    config = ast.literal_eval(input_str)
    if "version" not in config:
        return "Missing version"
    if "services" not in config:
        return "Missing services"
    services = config["services"]
    for svc_name, svc_config in services.items():
        for dep in svc_config.get("depends_on", []):
            if dep not in services:
                return f"Missing dependency: {dep}"
    return "Valid"


if __name__ == "__main__":
    print(validate_compose(sys.argv[1]))
