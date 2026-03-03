"""Compatibility entrypoint for standardized naming.

This module keeps behavior identical by importing the historical
`pandas_exemple` script, which executes on import.
"""

from pandas_exemple import *  # noqa: F401,F403
