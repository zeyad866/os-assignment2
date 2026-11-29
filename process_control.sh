#!/bin/bash
# Exercises 2-4: starting, stopping, pausing and resuming a process.

echo "== Exercise 2: start a process in the background =="
sleep 300 &
PID=$!
sleep 0.5   # give the background process a moment to start
echo "Started 'sleep 300' in the background with PID $PID"
jobs -l

echo
echo "== Exercise 4: pause the process (kill -STOP) =="
kill -STOP "$PID"
ps -o pid,stat,cmd -p "$PID"      # STAT 'T' = stopped

echo
echo "== Exercise 4: resume the process (kill -CONT) =="
kill -CONT "$PID"
ps -o pid,stat,cmd -p "$PID"      # STAT 'S' = sleeping (running again)

echo
echo "== Exercise 3: find the PID, stop it with kill, verify =="
ps aux | grep "[s]leep 300$"
kill "$PID"
wait "$PID" 2>/dev/null
echo "After kill:"
ps aux | grep "[s]leep 300$" || echo "No 'sleep 300' process is running any more."
