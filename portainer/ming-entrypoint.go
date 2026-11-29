package main

import (
	"fmt"
	"os"
	"syscall"
	"time"
)

func main() {
	if os.Getenv("ENABLE_PORTAINER") == "false" {
		fmt.Println("portainer is disabled; keeping container idle")
		for {
			time.Sleep(time.Hour)
		}
	}

	args := append([]string{"/portainer"}, os.Args[1:]...)
	if err := syscall.Exec("/portainer", args, os.Environ()); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
