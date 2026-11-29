package main

import (
	"fmt"
	"os"
	"syscall"
)

func main() {
	if os.Getenv("ENABLE_PORTAINER") == "false" {
		fmt.Println("portainer is disabled")
		return
	}

	args := append([]string{"/portainer"}, os.Args[1:]...)
	if err := syscall.Exec("/portainer", args, os.Environ()); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
